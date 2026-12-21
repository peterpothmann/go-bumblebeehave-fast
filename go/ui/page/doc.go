// Package page shows the run of a model as a page in the web browser.
//
// Show serves the page (the folder static: HTML, CSS, JavaScript) on this computer and answers its requests from a Run,
// which the model program implements. The types of run.go are the format of the data: the page gets them as JSON.
//
// The package knows no model: it imports only the standard library (TestImports).
package page
