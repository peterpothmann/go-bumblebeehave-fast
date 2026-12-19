package main

import (
	"bytes"
	"io"
	"net/http"
	"strings"
	"testing"
)

// TestUISameOutput: a run shown as a page writes the daily output of the run without the page, byte for byte. Ended in
// the page, it writes the days up to then.
func TestUISameOutput(t *testing.T) {
	without := t.TempDir()
	c := parse(t, "-s", "4", "--days", "150", "-o", without)
	if err := c.run(io.Discard); err != nil {
		t.Fatal(err)
	}
	path, _ := outputOf(without, "example_farm")
	want := readFile(t, path)

	for _, tc := range []struct {
		name  string
		steps []string // days of each step
		days  int      // days run
	}{
		{"to the end", []string{"1", "99", "100"}, 150},
		{"ended before", []string{"40"}, 40},
	} {
		t.Run(tc.name, func(t *testing.T) {
			out := t.TempDir()
			c := parse(t, "-s", "4", "--days", "150", "-o", out)
			c.UI = true
			c.openPage = func(url string) error {
				go func() {
					for _, path := range append(stepPaths(tc.steps), "api/end") {
						answer, err := http.Post(url+path, "", nil)
						if err != nil {
							t.Error(err)
							return
						}
						answer.Body.Close()
					}
				}()
				return nil
			}
			var log bytes.Buffer
			if err := c.run(&log); err != nil {
				t.Fatal(err)
			}
			path, _ := outputOf(out, "example_farm")
			lines := bytes.SplitAfter(want, []byte("\n"))
			if got := readFile(t, path); !bytes.Equal(got, bytes.Join(lines[:1+tc.days], nil)) {
				t.Errorf("the output differs from the first %d days of the run without the page", tc.days)
			}
			if !strings.Contains(log.String(), "the run is shown at http://127.0.0.1:") {
				t.Errorf("log %q, want the address", log.String())
			}
		})
	}
}

// stepPaths returns the requests that step the run by each number of days.
func stepPaths(days []string) []string {
	var out []string
	for _, d := range days {
		out = append(out, "api/step?days="+d)
	}
	return out
}
