package page

import (
	"context"
	"embed"
	"encoding/json"
	"errors"
	"fmt"
	"io"
	"io/fs"
	"net"
	"net/http"
	"os"
	"os/exec"
	"os/signal"
	"path"
	"runtime"
	"strconv"
	"strings"
	"sync"
	"time"
)

// static holds the files of the page.
//
//go:embed static
var static embed.FS

// contentTypes are the media types of the page files by extension. They are fixed here because package mime asks the
// Windows registry, where .js can have a type with which browsers refuse to run a script module.
var contentTypes = map[string]string{
	".html":  "text/html; charset=utf-8",
	".css":   "text/css; charset=utf-8",
	".js":    "text/javascript; charset=utf-8",
	".txt":   "text/plain; charset=utf-8",
	".woff2": "font/woff2",
}

const (
	// maxStepDays is the largest number of days of one step request. The page cannot end the run within a request.
	maxStepDays = 365
	// closedPageWait is how long the run waits for a page after the last one was closed, e.g. while it reloads.
	closedPageWait = 10 * time.Second
	// shutdownWait is how long the server waits for its last answers at the end.
	shutdownWait = 2 * time.Second
)

// Config holds the settings of the page.
type Config struct {
	Log io.Writer // gets the address of the page and why the run ended

	// Open opens the address in a web browser. OpenBrowser, or a test.
	Open func(url string) error
	// ClosedPageWait is how long the run waits for a page after the last one was closed. 10 s if not set.
	ClosedPageWait time.Duration
	// Explain holds a page that explains the model, index.html and its files. It is served at /explain/ and may use the
	// files of the page. nil without such a page.
	Explain fs.FS
}

// Show shows run as a page in the web browser and steps it day by day, as the page asks for it. It returns when the
// user ends the run in the page, closes the page or presses Ctrl+C. The run then stays at the day it has reached.
//
// The server of the page listens on 127.0.0.1 only and answers no page of another origin.
func Show(run Run, cfg Config) error {
	listener, err := net.Listen("tcp", "127.0.0.1:0")
	if err != nil {
		return err
	}
	if cfg.ClosedPageWait == 0 {
		cfg.ClosedPageWait = closedPageWait
	}
	ws := &webServer{record: newRecord(run), explain: cfg.Explain, wait: cfg.ClosedPageWait,
		ended: make(chan struct{})}
	srv := &http.Server{Handler: ws.handler(), ReadHeaderTimeout: 10 * time.Second}
	failed := make(chan error, 1)
	go func() { failed <- srv.Serve(listener) }()

	// The first Ctrl+C ends the run, which still writes its output. A second one stops the program.
	interrupt, stopInterrupt := signal.NotifyContext(context.Background(), os.Interrupt)
	defer stopInterrupt()
	stopWaiting := context.AfterFunc(interrupt, func() {
		stopInterrupt()
		ws.end("Ctrl+C")
	})
	defer stopWaiting()

	url := "http://" + listener.Addr().String() + "/"
	fmt.Fprintf(cfg.Log, "the run is shown at %s (Ctrl+C ends it)\n", url)
	if err := cfg.Open(url); err != nil {
		fmt.Fprintf(cfg.Log, "open this address in a web browser (%v)\n", err)
	}

	select {
	case <-ws.ended:
		fmt.Fprintf(cfg.Log, "run ended: %s\n", ws.reason)
	case err = <-failed:
	}
	ctx, cancel := context.WithTimeout(context.Background(), shutdownWait)
	defer cancel()
	if srv.Shutdown(ctx) != nil {
		srv.Close()
	}
	ws.end("server failed") // no effect after a normal end
	ws.mu.Lock()            // waits for a step that still runs, later ones see the end
	defer ws.mu.Unlock()
	return err
}

// OpenBrowser opens url in the web browser of the user.
func OpenBrowser(url string) error {
	var cmd *exec.Cmd
	switch runtime.GOOS {
	case "windows":
		cmd = exec.Command("rundll32", "url.dll,FileProtocolHandler", url)
	case "darwin":
		cmd = exec.Command("open", url)
	default:
		if os.Getenv("DISPLAY") == "" && os.Getenv("WAYLAND_DISPLAY") == "" {
			return errors.New("no display") // xdg-open could start a text browser in the terminal
		}
		cmd = exec.Command("xdg-open", url)
	}
	if err := cmd.Start(); err != nil {
		return err
	}
	go func() { _ = cmd.Wait() }()
	return nil
}

// webServer answers the requests of the page:
//
//	GET  /api/run                  the run so far (runAnswer)
//	GET  /api/landscape?number=N   the landscape N (Landscape)
//	POST /api/step?days=N          simulates N days, fewer at the end of the run, and returns them (a list of Day)
//	POST /api/end                  ends the run
//	GET  /api/alive                stays open as long as the page, sends the event "end" when the run has ended
//
// and serves the files of the page and of the page that explains the model.
type webServer struct {
	mu     sync.Mutex // one request at a time uses the run, none after the end
	record *record

	explain fs.FS // Config.Explain

	pageMu sync.Mutex
	pages  int         // open pages (/api/alive)
	timer  *time.Timer // ends the run after the last page was closed, nil before
	wait   time.Duration

	endOnce sync.Once
	ended   chan struct{} // closed at the end of the run
	reason  string        // why the run ended, set before ended is closed
}

// end ends the run. Only the first call counts.
func (ws *webServer) end(reason string) {
	ws.endOnce.Do(func() {
		ws.reason = reason
		close(ws.ended)
	})
}

func (ws *webServer) handler() http.Handler {
	mux := http.NewServeMux()
	mux.HandleFunc("GET /api/run", func(w http.ResponseWriter, _ *http.Request) {
		ws.answer(w, func() any { return ws.all() })
	})
	mux.HandleFunc("GET /api/landscape", ws.landscape)
	mux.HandleFunc("POST /api/step", ws.step)
	mux.HandleFunc("POST /api/end", func(w http.ResponseWriter, _ *http.Request) {
		w.WriteHeader(http.StatusNoContent)
		ws.end("ended in the page")
	})
	mux.HandleFunc("GET /api/alive", ws.alive)
	mux.HandleFunc("GET /", func(w http.ResponseWriter, r *http.Request) {
		serveFile(w, r, static, "static"+r.URL.Path)
	})
	if ws.explain != nil {
		mux.HandleFunc("GET /explain/", func(w http.ResponseWriter, r *http.Request) {
			serveFile(w, r, ws.explain, strings.TrimPrefix(r.URL.Path, "/explain/"))
		})
	}
	return localOnly(http.NewCrossOriginProtection().Handler(mux))
}

// localOnly answers only requests to this computer by name. Another web site can point its own name to 127.0.0.1
// (DNS rebinding) and would otherwise count as the origin of the page. The port is not checked, because a tunnel
// (ssh -L) can change it.
func localOnly(next http.Handler) http.Handler {
	return http.HandlerFunc(func(w http.ResponseWriter, r *http.Request) {
		host, _, err := net.SplitHostPort(r.Host)
		if err != nil {
			host = r.Host // without port
		}
		if host != "127.0.0.1" && host != "localhost" {
			http.Error(w, "unknown host", http.StatusForbidden)
			return
		}
		next.ServeHTTP(w, r)
	})
}

// serveFile serves the file name of files. A name that ends with / or is empty stands for the index.html there.
func serveFile(w http.ResponseWriter, r *http.Request, files fs.FS, name string) {
	if name == "" || strings.HasSuffix(name, "/") {
		name += "index.html"
	}
	data, err := fs.ReadFile(files, name) // refuses names with ..
	if err != nil {
		http.NotFound(w, r)
		return
	}
	w.Header().Set("Content-Type", contentTypes[path.Ext(name)])
	w.Header().Set("Cache-Control", "no-cache")
	_, _ = w.Write(data)
}

// runAnswer is everything a page needs when it is opened.
type runAnswer struct {
	Info      Info  `json:"info"`
	KeptDays  int   `json:"keptDays"`
	Days      []Day `json:"days"`      // by tick
	Explained bool  `json:"explained"` // there is a page that explains the model
}

func (ws *webServer) all() runAnswer {
	return runAnswer{Info: ws.record.info, KeptDays: keptDays, Days: ws.record.days, Explained: ws.explain != nil}
}

// step simulates the days of the request.
func (ws *webServer) step(w http.ResponseWriter, r *http.Request) {
	days, err := strconv.Atoi(r.URL.Query().Get("days"))
	if err != nil || days < 1 || days > maxStepDays {
		http.Error(w, fmt.Sprintf("days must be a number from 1 to %d", maxStepDays), http.StatusBadRequest)
		return
	}
	ws.answer(w, func() any { return ws.record.step(days) })
}

// landscape answers with the landscape of the request. A day names a landscape only after the record has it.
func (ws *webServer) landscape(w http.ResponseWriter, r *http.Request) {
	number, err := strconv.Atoi(r.URL.Query().Get("number"))
	if err != nil {
		http.Error(w, "number must be the number of a landscape", http.StatusBadRequest)
		return
	}
	ws.answer(w, func() any {
		if l, ok := ws.record.landscapes[number]; ok {
			return l
		}
		return nil
	})
}

// answer writes the result of use as JSON, or an error if there is none or the run has ended.
func (ws *webServer) answer(w http.ResponseWriter, use func() any) {
	ws.mu.Lock()
	defer ws.mu.Unlock()
	select {
	case <-ws.ended:
		http.Error(w, "the run has ended", http.StatusConflict)
		return
	default:
	}
	result := use()
	if result == nil {
		http.Error(w, "not in this run", http.StatusNotFound)
		return
	}
	data, err := json.Marshal(result)
	if err != nil {
		http.Error(w, err.Error(), http.StatusInternalServerError)
		return
	}
	w.Header().Set("Content-Type", "application/json")
	w.Header().Set("Cache-Control", "no-store")
	_, _ = w.Write(data)
}

// alive counts the open pages: each holds this request open (an EventSource, which connects again after a lost
// connection). When the last page is closed and none opens within ws.wait, the run ends.
func (ws *webServer) alive(w http.ResponseWriter, r *http.Request) {
	ws.pageMu.Lock()
	ws.pages++
	if ws.timer != nil {
		ws.timer.Stop()
	}
	ws.pageMu.Unlock()
	defer func() {
		ws.pageMu.Lock()
		defer ws.pageMu.Unlock()
		ws.pages--
		if ws.pages == 0 {
			ws.timer = time.AfterFunc(ws.wait, ws.endWithoutPage)
		}
	}()

	w.Header().Set("Content-Type", "text/event-stream")
	w.Header().Set("Cache-Control", "no-store")
	fmt.Fprint(w, "retry: 1000\n\n")
	if err := http.NewResponseController(w).Flush(); err != nil {
		return
	}
	select {
	case <-r.Context().Done(): // the page was closed
	case <-ws.ended:
		fmt.Fprintf(w, "event: end\ndata: %s\n\n", ws.reason)
	}
}

// endWithoutPage ends the run unless a page was opened again.
func (ws *webServer) endWithoutPage() {
	ws.pageMu.Lock()
	defer ws.pageMu.Unlock()
	if ws.pages == 0 {
		ws.end("the page was closed")
	}
}
