package page

import (
	"bufio"
	"encoding/json"
	"fmt"
	"go/parser"
	"go/token"
	"io"
	"net/http"
	"path/filepath"
	"strings"
	"testing"
	"time"
)

// testRun is a run without a model that counts the days.
type testRun struct{ tick int64 }

func (r *testRun) Landscape() Landscape { return Landscape{Title: "test"} }
func (r *testRun) State() State         { return State{Tick: r.tick} }
func (r *testRun) Step(days int)        { r.tick += int64(days) }

// showPage shows a testRun and calls page with its address in place of a web browser. It returns
// the log when the run has ended.
func showPage(t *testing.T, wait time.Duration, page func(url string)) string {
	t.Helper()
	var log strings.Builder
	done := make(chan error, 1)
	go func() {
		done <- Show(&testRun{}, Config{Log: &log, ClosedPageWait: wait,
			Open: func(url string) error {
				go page(url)
				return nil
			}})
	}()
	select {
	case err := <-done:
		if err != nil {
			t.Fatal(err)
		}
	case <-time.After(time.Minute):
		t.Fatal("the run does not end")
	}
	return log.String()
}

// call sends a request and returns status and body. Errors give status 0.
func call(method, url string, change func(*http.Request)) (int, string) {
	r, err := http.NewRequest(method, url, nil)
	if err != nil {
		return 0, err.Error()
	}
	if change != nil {
		change(r)
	}
	answer, err := http.DefaultClient.Do(r)
	if err != nil {
		return 0, err.Error()
	}
	defer answer.Body.Close()
	body, err := io.ReadAll(answer.Body)
	if err != nil {
		return 0, err.Error()
	}
	return answer.StatusCode, string(body)
}

func TestShowRequests(t *testing.T) {
	log := showPage(t, time.Minute, func(url string) {
		defer call("POST", url+"api/end", nil) // also after a failure, so that the run ends

		for _, f := range []struct{ path, contentType string }{
			{"", "text/html"}, {"style.css", "text/css"}, {"app.js", "text/javascript"},
			{"map.js", "text/javascript"}, {"server.js", "text/javascript"},
		} {
			answer, err := http.Get(url + f.path)
			if err != nil {
				t.Error(err)
				return
			}
			answer.Body.Close()
			if got := answer.Header.Get("Content-Type"); answer.StatusCode != 200 || !strings.HasPrefix(got, f.contentType) {
				t.Errorf("%q: status %d, type %q, want %q", f.path, answer.StatusCode, got, f.contentType)
			}
		}

		status, body := call("POST", url+"api/step?days=30", nil)
		var state State
		if err := json.Unmarshal([]byte(body), &state); status != 200 || err != nil || state.Tick != 30 {
			t.Errorf("step: status %d, error %v, tick %d, want tick 30", status, err, state.Tick)
		}

		for _, c := range []struct {
			name, method, path string
			change             func(*http.Request)
			want               int
		}{
			{"missing file", "GET", "missing.js", nil, 404},
			{"no days", "POST", "api/step", nil, 400},
			{"days 0", "POST", "api/step?days=0", nil, 400},
			{"too many days", "POST", "api/step?days=366", nil, 400},
			{"step by GET", "GET", "api/step?days=1", nil, 404}, // falls to the files of the page
			{"page of another site", "POST", "api/step?days=1",
				func(r *http.Request) { r.Header.Set("Origin", "https://example.org") }, 403},
			{"other name for this computer", "GET", "api/state",
				func(r *http.Request) { r.Host = "example.org" }, 403},
			{"tunnel with another port", "GET", "api/state",
				func(r *http.Request) { r.Host = "localhost:9999" }, 200},
		} {
			if status, body := call(c.method, url+c.path, c.change); status != c.want {
				t.Errorf("%s: status %d (%s), want %d", c.name, status, body, c.want)
			}
		}
		if _, body := call("GET", url+"api/state", nil); !strings.Contains(body, `"tick":30,`) {
			t.Errorf("a refused request stepped the model: %s", body)
		}
	})
	if !strings.Contains(log, "run ended: ended in the page") {
		t.Errorf("log %q", log)
	}
}

// TestShowClosedPage: the run goes on while a page reloads and ends when the last page is closed.
func TestShowClosedPage(t *testing.T) {
	const wait = 300 * time.Millisecond
	log := showPage(t, wait, func(url string) {
		for i := range 2 {
			answer, err := http.Get(url + "api/alive")
			if err != nil {
				t.Error(err)
				return
			}
			time.Sleep(2 * wait) // longer than the wait for a page: the open page keeps the run going
			if status, body := call("GET", url+"api/state", nil); status != 200 {
				t.Errorf("page %d open: status %d (%s)", i, status, body)
			}
			answer.Body.Close()
		}
	})
	if !strings.Contains(log, "run ended: the page was closed") {
		t.Errorf("log %q", log)
	}
}

// TestShowTellsEnd: an open page gets the event "end" with the reason.
func TestShowTellsEnd(t *testing.T) {
	event := make(chan string, 1)
	showPage(t, time.Minute, func(url string) {
		answer, err := http.Get(url + "api/alive")
		if err != nil {
			event <- err.Error()
			call("POST", url+"api/end", nil)
			return
		}
		defer answer.Body.Close()
		if status, body := call("POST", url+"api/end", nil); status != http.StatusNoContent {
			event <- fmt.Sprint(status, body)
			return
		}
		lines := bufio.NewScanner(answer.Body)
		for lines.Scan() {
			if lines.Text() == "event: end" && lines.Scan() {
				event <- lines.Text()
				return
			}
		}
		event <- "no event"
	})
	if got := <-event; got != "data: ended in the page" {
		t.Errorf("event %q", got)
	}
}

// TestImports: the package imports only the standard library, so it can show the run of any model.
func TestImports(t *testing.T) {
	files, err := filepath.Glob("*.go")
	if err != nil || len(files) == 0 {
		t.Fatalf("%d files, error %v", len(files), err)
	}
	for _, name := range files {
		f, err := parser.ParseFile(token.NewFileSet(), name, nil, parser.ImportsOnly)
		if err != nil {
			t.Fatal(err)
		}
		for _, i := range f.Imports {
			path := strings.Trim(i.Path.Value, `"`)
			first, _, _ := strings.Cut(path, "/")
			if strings.ContainsAny(first, ".-") { // a domain or the module of the model
				t.Errorf("%s imports %s", name, path)
			}
		}
	}
}
