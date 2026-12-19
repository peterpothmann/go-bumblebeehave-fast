package ui

import (
	"context"
	"embed"
	"encoding/json"
	"errors"
	"fmt"
	"io"
	"net"
	"net/http"
	"os"
	"os/exec"
	"os/signal"
	"path"
	"runtime"
	"strconv"
	"sync"
	"time"

	"go-bumblebeehave-fast/obs"

	"github.com/mlange-42/ark-tools/app"
)

// pageFiles are the files of the page.
//
//go:embed page
var pageFiles embed.FS

// contentTypes are the media types of the page files by extension. They are fixed here because package mime asks the
// Windows registry, where .js can have a type with which browsers refuse to run a script module.
var contentTypes = map[string]string{
	".html": "text/html; charset=utf-8",
	".css":  "text/css; charset=utf-8",
	".js":   "text/javascript; charset=utf-8",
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
	Title string    // the run, e.g. the name of the run file
	Log   io.Writer // gets the address of the page and why the run ended

	// Open opens the address in a web browser. OpenBrowser, or a test.
	Open func(url string) error
	// ClosedPageWait is how long the run waits for a page after the last one was closed. 10 s if not set.
	ClosedPageWait time.Duration
}

// Watch shows the run a as a page in the web browser and steps it day by day, as the page asks for it. a must be
// set up with all systems of the run but not initialized: Watch adds sys.Hooks, calls Initialize, Update once per
// day and Finalize, like a.Run, so the run gives the same results and output as without the page. counters must be a
// system of a.
//
// It returns when the user ends the run in the page, closes the page or presses Ctrl+C. The run then ends at the day
// it has reached. A failed day (panic) is returned as error.
//
// The server of the page listens on 127.0.0.1 only and answers no page of another origin.
func Watch(a *app.App, counters *obs.Counters, cfg Config) error {
	ses, err := newSession(a, counters, cfg.Title)
	if err != nil {
		return err
	}
	listener, err := net.Listen("tcp", "127.0.0.1:0")
	if err != nil {
		return errors.Join(err, ses.close())
	}
	if cfg.ClosedPageWait == 0 {
		cfg.ClosedPageWait = closedPageWait
	}
	ws := &webServer{ses: ses, wait: cfg.ClosedPageWait, ended: make(chan struct{})}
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
	return errors.Join(err, ses.close())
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
//	GET  /api/landscape     the landscape (pageLandscape)
//	GET  /api/state         the model at the end of the latest day (pageState)
//	POST /api/step?days=N   simulates N days, then as /api/state
//	POST /api/end           ends the run
//	GET  /api/alive         stays open as long as the page, sends the event "end" when the run has ended
//
// and serves the files of the page.
type webServer struct {
	mu  sync.Mutex // one request at a time uses the session, none after the end
	ses *session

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
	mux.HandleFunc("GET /api/landscape", func(w http.ResponseWriter, _ *http.Request) {
		ws.answer(w, func(s *session) any { return s.landscape() })
	})
	mux.HandleFunc("GET /api/state", func(w http.ResponseWriter, _ *http.Request) {
		ws.answer(w, func(s *session) any { return s.state() })
	})
	mux.HandleFunc("POST /api/step", ws.step)
	mux.HandleFunc("POST /api/end", func(w http.ResponseWriter, _ *http.Request) {
		w.WriteHeader(http.StatusNoContent)
		ws.end("ended in the page")
	})
	mux.HandleFunc("GET /api/alive", ws.alive)
	mux.HandleFunc("GET /", servePage)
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

// servePage serves the files of the page.
func servePage(w http.ResponseWriter, r *http.Request) {
	name := path.Clean(r.URL.Path)
	if name == "/" {
		name = "/index.html"
	}
	data, err := pageFiles.ReadFile("page" + name)
	if err != nil {
		http.NotFound(w, r)
		return
	}
	w.Header().Set("Content-Type", contentTypes[path.Ext(name)])
	w.Header().Set("Cache-Control", "no-cache")
	_, _ = w.Write(data)
}

// step simulates the days of the request.
func (ws *webServer) step(w http.ResponseWriter, r *http.Request) {
	days, err := strconv.Atoi(r.URL.Query().Get("days"))
	if err != nil || days < 1 || days > maxStepDays {
		http.Error(w, fmt.Sprintf("days must be a number from 1 to %d", maxStepDays), http.StatusBadRequest)
		return
	}
	ws.answer(w, func(s *session) any {
		s.step(days)
		return s.state()
	})
}

// answer writes the result of use as JSON, or an error after the end of the run.
func (ws *webServer) answer(w http.ResponseWriter, use func(*session) any) {
	ws.mu.Lock()
	defer ws.mu.Unlock()
	select {
	case <-ws.ended:
		http.Error(w, "the run has ended", http.StatusConflict)
		return
	default:
	}
	data, err := json.Marshal(use(ws.ses))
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
