// Package ui connects the model to the page in the web browser that shows one run while it runs
// (go-bumblebeehave-fast --ui, Watch).
//
// driver steps the model, modelState, landscape and debugReader read it, and session describes it in the format of
// package page, which holds the page and its server and knows nothing of the model.
package ui
