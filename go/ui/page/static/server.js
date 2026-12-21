// The run in the model program, which serves this page (server.go describes the requests, run.go the data).

async function request(method, path) {
  let answer;
  try {
    answer = await fetch(path, { method });
  } catch {
    throw new Error("The program does not answer. Was it stopped?");
  }
  if (!answer.ok) {
    throw new Error((await answer.text()).trim());
  }
  return answer.status === 204 ? null : answer.json();
}

export class ServerRun {
  // ended is called with the reason when the run has ended, lost when the connection to the program breaks.
  constructor({ ended, lost }) {
    // The program counts the open pages by this connection and ends the run when the last page is closed.
    const alive = new EventSource("api/alive");
    alive.addEventListener("end", (event) => {
      alive.close();
      ended(event.data);
    });
    alive.addEventListener("error", lost);
  }

  landscape() {
    return request("GET", "api/landscape");
  }

  state() {
    return request("GET", "api/state");
  }

  // step simulates days days (1 to 365) and returns the state at the end of the last one.
  step(days) {
    return request("POST", `api/step?days=${days}`);
  }

  end() {
    return request("POST", "api/end");
  }
}
