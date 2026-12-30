// Express frontend: serves a form and forwards it to the Flask backend.
const express = require("express");

const app = express();
const PORT = process.env.PORT || 3000;
const BACKEND_URL = process.env.BACKEND_URL || "http://127.0.0.1:5000";

app.use(express.urlencoded({ extended: false }));

const escapeHtml = (text) =>
  String(text).replace(/[&<>"']/g, (c) =>
    ({ "&": "&amp;", "<": "&lt;", ">": "&gt;", '"': "&quot;", "'": "&#39;" })[c]
  );

const page = (body) => `<!doctype html>
<html lang="en">
<head><meta charset="utf-8"><title>Express + Flask</title></head>
<body style="font-family:sans-serif;max-width:40rem;margin:3rem auto;padding:0 1rem">
  <h1>Express frontend</h1>
  <form method="post" action="/submit">
    <input name="name" placeholder="Your name" required maxlength="50">
    <button type="submit">Send to Flask</button>
  </form>
  ${body}
</body>
</html>`;

async function callBackend(path, options = {}) {
  const res = await fetch(`${BACKEND_URL}${path}`, {
    ...options,
    signal: AbortSignal.timeout(5000),
  });
  return res.json();
}

app.get("/health", (req, res) => res.json({ status: "ok" }));

app.get("/", async (req, res) => {
  let status;
  try {
    const data = await callBackend("/api");
    status = `Backend is <b>${escapeHtml(data.status)}</b> (host ${escapeHtml(data.host)})`;
  } catch {
    status = "Backend is <b>not reachable</b>";
  }
  res.send(page(`<p>${status}</p>`));
});

app.post("/submit", async (req, res) => {
  try {
    const data = await callBackend("/api/greet", {
      method: "POST",
      headers: { "Content-Type": "application/json" },
      body: JSON.stringify({ name: req.body.name }),
    });
    res.send(page(`<p>${escapeHtml(data.message || data.error)}</p>`));
  } catch {
    res.status(502).send(page("<p>Could not reach the backend.</p>"));
  }
});

app.listen(PORT, "0.0.0.0", () => console.log(`Frontend on ${PORT}, backend ${BACKEND_URL}`));
