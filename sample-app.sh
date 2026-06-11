#!/bin/bash
# sample-app.sh — a placeholder Domino app entry point.
#
# Serves a single nicely-formatted homepage on port 8888 (the port Domino
# routes app traffic to). It stands in for a real provisioned application
# such as "Task Manager", so you can see what an RAC-created app looks like
# end-to-end without building the real thing.
#
# To use as a Domino App: set the app's entry point to this file. No Python
# packages required — uses only the standard library.
set -euo pipefail

python3 - <<'PY'
from http.server import BaseHTTPRequestHandler, HTTPServer

HTML = """<!doctype html>
<html lang="en">
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>Placeholder App — RAC</title>
  <style>
    :root {
      --ink: #0f1b2d;
      --muted: #5a6b82;
      --accent: #1a73c2;
      --accent-2: #16a394;
      --card: #ffffff;
    }
    * { box-sizing: border-box; }
    html, body { height: 100%; margin: 0; }
    body {
      font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, Helvetica, Arial, sans-serif;
      color: var(--ink);
      background: linear-gradient(135deg, #eef3fb 0%, #e7f6f2 100%);
      display: flex; align-items: center; justify-content: center;
      padding: 24px;
    }
    .card {
      background: var(--card);
      max-width: 620px; width: 100%;
      border-radius: 16px;
      box-shadow: 0 10px 40px rgba(15, 27, 45, 0.12);
      padding: 44px 48px;
      border: 1px solid rgba(15, 27, 45, 0.06);
    }
    .badge {
      display: inline-flex; align-items: center; gap: 8px;
      font-size: 12px; font-weight: 600; letter-spacing: .04em; text-transform: uppercase;
      color: var(--accent-2); background: rgba(22, 163, 148, 0.10);
      padding: 6px 12px; border-radius: 999px; margin-bottom: 22px;
    }
    .dot { width: 8px; height: 8px; border-radius: 50%; background: var(--accent-2);
           box-shadow: 0 0 0 0 rgba(22,163,148,.5); animation: pulse 2s infinite; }
    @keyframes pulse {
      0%   { box-shadow: 0 0 0 0 rgba(22,163,148,.45); }
      70%  { box-shadow: 0 0 0 9px rgba(22,163,148,0); }
      100% { box-shadow: 0 0 0 0 rgba(22,163,148,0); }
    }
    h1 { font-size: 26px; line-height: 1.25; margin: 0 0 14px; }
    p.lead { font-size: 17px; line-height: 1.6; color: var(--ink); margin: 0 0 18px; }
    p.sub  { font-size: 14px; line-height: 1.6; color: var(--muted); margin: 0; }
    .rule { height: 1px; background: rgba(15,27,45,.08); margin: 26px 0 18px; }
    .foot { display: flex; align-items: center; gap: 10px; font-size: 13px; color: var(--muted); }
    .pill { font-weight: 700; color: var(--accent); }
  </style>
</head>
<body>
  <main class="card">
    <span class="badge"><span class="dot"></span> Running</span>
    <h1>Placeholder Application</h1>
    <p class="lead">
      This is a dummy placeholder application, representing applications like
      <strong>Task Manager</strong> that you might create with RAC.
    </p>
    <p class="sub">
      In a real reporting activity, an app like this would be provisioned and wired
      into your project automatically — with the right environment, access, and
      taxonomy tags — so your team has a working tool the moment the activity is created.
    </p>
    <div class="rule"></div>
    <div class="foot">
      <span class="pill">RAC</span><span>· Reporting Activity Creator · placeholder app</span>
    </div>
  </main>
</body>
</html>
"""

class Handler(BaseHTTPRequestHandler):
    def do_GET(self):
        body = HTML.encode("utf-8")
        self.send_response(200)
        self.send_header("Content-Type", "text/html; charset=utf-8")
        self.send_header("Content-Length", str(len(body)))
        self.end_headers()
        self.wfile.write(body)

    def log_message(self, *args):  # keep the app log quiet
        pass

print("Placeholder app listening on 0.0.0.0:8888", flush=True)
HTTPServer(("0.0.0.0", 8888), Handler).serve_forever()
PY
