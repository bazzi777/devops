
from flask import Flask

app = Flask(__name__)

@app.route("/")
def home():
    return "Hello! Welcome to DevOps Mastery Challenge"

@app.route("/health")
def health():
    return {"status": "UP"}

@app.route("/about")
def about():
    return "DevOps Mastery Challenge - About Page"

if __name__ == "__main__":
    app.run(host="0.0.0.0", port=5000)
