# Page of `go-bumblebeehave-fast --ui`

Shows one run as a page in the web browser while it runs. The output is the same as without the page.

```shell
cd go
go run . --ui                                         # example farm
go run . --ui -c compare/scenarios/step8_species.yaml -o output
```

- **One run only:** one run file, `repetitions` 1, no `variations`.
- **End:** `End run`, Ctrl+C in the terminal, or closing the page (after 10 s). The output holds the days up to then.
- **Pause:** the run pauses while the page is in the background.
- **Remote computer:** `ssh -L 8080:127.0.0.1:PORT HOST` with the port of the printed address, then open
  `http://localhost:8080/`.

## Using the page

- **Map:** circles are flower patches, the stronger the yellow, the more of their flower species are in flower. Clumps
  of three wax pots are colonies, the larger, the more bees. Point at one for its numbers, click it for details.
- **Lines:** the patches that the bees of a colony know, the thicker, the more bees.
- **Legends:** point at a habitat type to see its patches, at a bee species to see its season in the timeline. Click a
  species to hide its colonies.
- **How the model works:** the button opens a second page that explains the processes one by one, for a year and for a
  day, with the rules of the model and the names of the NetLogo procedures. It is a made-up story, not a run of the
  model. `Back`, `Next` or `←`, `→` go to another step. It is also online, without the program:
  <https://peterpothmann.github.io/go-bumblebeehave-fast/explain/>.
- **Going back:** drag the timeline, click a chart or press `←`. The last 730 days are kept with all data.

| Key | Action |
| --- | --- |
| `Space` | play or pause |
| `→`, `←` | one day forward or back, held down: at the selected speed |
| `↑`, `↓` | speed |
| `Esc` | close the details |

## Code

| File | Content |
| --- | --- |
| `page/static/` | the page: HTML, CSS, JavaScript, fonts (SIL Open Font License) |
| `page/server.go`, `record.go` | the server on 127.0.0.1 and the days it keeps |
| `page/run.go` | the interface `Run` and the data that a model gives to the page |
| `explain/` | the page "How the model works". It uses `style.css`, `format.js` and `pen.js` of `page/static/` |
| `session.go` | implements `page.Run` for GO-BumbleBEEHAVE-fast |
| `driver.go` | steps the model by days, parts of a day or bee turns |
| `live.go`, `landscape.go`, `debug.go` | read the model |

The package `page` knows no model. Another model can use it: it implements `page.Run` and calls `page.Show`.
