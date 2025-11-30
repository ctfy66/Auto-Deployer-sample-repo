from flask import Flask

app = Flask(__name__)


@app.route("/")
def index() -> str:
    return "Hello from Auto-Deployer sample app!"


if __name__ == "__main__":
    app.run(host="0.0.0.0", port=8000)
