from flask import Flask, jsonify
from prometheus_client import Counter, generate_latest, CONTENT_TYPE_LATEST

app = Flask(__name__)

# Prometheus metrics
REQUEST_COUNT = Counter(
    "app_request_count_total",
    "Total number of requests",
    ["endpoint"]
)

@app.route("/")
def home():
    REQUEST_COUNT.labels(endpoint="/").inc()
    return jsonify({
        "status": "ok",
        "message": "Hello from pet-project DevOps app! 🚀",
        "version": "1.0.0"
    })

@app.route("/health")
def health():
    REQUEST_COUNT.labels(endpoint="/health").inc()
    return jsonify({"status": "healthy"}), 200

@app.route("/metrics")
def metrics():
    """Expose Prometheus metrics."""
    return generate_latest(), 200, {"Content-Type": CONTENT_TYPE_LATEST}

if __name__ == "__main__":
    app.run(host="0.0.0.0", port=5000)
