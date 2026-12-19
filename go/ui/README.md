# Page of `go-bumblebeehave-fast --ui`

`go-bumblebeehave-fast --ui` shows one run as a page in the web browser while it runs.

```shell
cd go
go run . --ui                                         # example farm
go run . --ui -c compare/scenarios/step8_species.yaml -o output
```

The program prints the address of the page and opens it in the web browser.

- **Run:** the normal run of the command line. The output and the provenance are the same as without the page. One run
  only: one run file, `repetitions` 1, no `variations`.
- **End:** the run ends on the day it has reached with `End run`, with Ctrl+C in the terminal, or 10 s after the last
  page was closed (so a page can reload). The output then holds the days up to then.
- **Background:** the run pauses while the page is in the background, e.g. in a hidden tab.
- **Remote computer:** the page is reachable only from the computer that runs the program. From another computer,
  open a tunnel to the port in the printed address: `ssh -L 8080:127.0.0.1:PORT HOST`, then open
  `http://localhost:8080/`.

| Key | Action |
| --- | --- |
| `Space` | play or pause |
| `→` | one day, held down: runs at the selected speed |
| `↑`, `↓` | speed |

How it works:

| File | Content |
| --- | --- |
| `page/static/` | the page: HTML, CSS and JavaScript modules, built into the program (`go:embed`) |
| `page/static/server.js` | the requests to the program, the only file of the page that knows them |
| `page/server.go` | server on 127.0.0.1: the files of the page and the requests |
| `page/run.go` | what a model gives to the page: the interface `Run` and the data in JSON |
| `session.go` | implements `page.Run`: steps the run by days and describes landscape and state |
| `driver.go` | steps the model by days, by parts of a day or by bee turns |
| `live.go`, `landscape.go`, `debug.go` | read the model |

The package `page` knows no model and imports only the standard library, so another model can use the same page: it
implements `page.Run` and calls `page.Show`. Everything that knows the model is in the package `ui`.

The tests run without a web browser.
