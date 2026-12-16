const RECONNECT_DELAY = 1000;
let currentHTML: string | undefined;

function connectLiveReload() {
  const socket = new WebSocket(
    "/api/v1/live_reload" + window.location.pathname,
  );

  socket.onmessage = (event: MessageEvent<string>) => {
    // Poet sends the current page on connection. Applying that markup again
    // would disable controls that the page has already initialized.
    if (currentHTML === undefined) {
      currentHTML = event.data;
    } else if (currentHTML !== event.data) {
      // Re-run the page's normal initialization on a real edit.
      window.location.reload();
    }
  };

  socket.onclose = () => window.setTimeout(connectLiveReload, RECONNECT_DELAY);
}

connectLiveReload();
