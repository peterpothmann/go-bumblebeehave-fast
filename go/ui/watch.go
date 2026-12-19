package ui

import (
	"embed"
	"errors"
	"io/fs"

	"go-bumblebeehave-fast/obs"
	"go-bumblebeehave-fast/ui/page"

	"github.com/mlange-42/ark-tools/app"
)

// explanation holds the page "How the model works".
//
//go:embed explain
var explanation embed.FS

// Watch shows the run a as a page in the web browser (page.Show), titled with title, e.g. the name of the run file. a
// must be set up with all systems of the run but not initialized: Watch adds sys.Hooks, calls Initialize, Update once
// per day and Finalize, like a.Run, so the run gives the same results and output as without the page. counters must be
// a system of a.
//
// The page has a link to the page that explains the model (folder explain).
//
// It returns when the user ends the run. The run then ends at the day it has reached. A failed day (panic) is returned
// as error.
func Watch(a *app.App, counters *obs.Counters, title string, cfg page.Config) error {
	s, err := newSession(a, counters, title)
	if err != nil {
		return err
	}
	cfg.Explain, err = fs.Sub(explanation, "explain")
	if err == nil {
		err = page.Show(s, cfg)
	}
	return errors.Join(err, s.close())
}
