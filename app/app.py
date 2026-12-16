import os
from flask import Flask, jsonify

app = Flask(__name__)


@app.get("/")
def index():
    return jsonify(message="Hello from Flask", version=os.getenv("APP_VERSION", "dev"))


@app.get("/healthz")
def healthz():
    return jsonify(status="ok"), 200



@app.get("/hello/<nom>")
def hello(nom):
    return jsonify(message=f"Bonjour {nom}")




def lister():
    import subprocess
    return subprocess.run("ls", shell=True)

