"""Flask backend: a small JSON API used by the Express frontend."""
import os
import socket

from flask import Flask, jsonify, request

app = Flask(__name__)


@app.get("/")
@app.get("/api")
def index():
    return jsonify(service="flask-backend", status="running", host=socket.gethostname())


@app.get("/api/health")
def health():
    return jsonify(status="ok")


@app.post("/api/greet")
def greet():
    data = request.get_json(silent=True) or {}
    name = str(data.get("name", "")).strip()[:50]
    if not name:
        return jsonify(error="name is required"), 400
    return jsonify(message=f"Hello {name}, this reply came from Flask!", host=socket.gethostname())


if __name__ == "__main__":
    app.run(host="0.0.0.0", port=int(os.getenv("PORT", "5000")))
