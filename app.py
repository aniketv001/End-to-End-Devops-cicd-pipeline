from flask import Flask, jsonify

app = Flask(__name__)

@app.route('/')
def home():
    """Home route returning a success message."""
    return "DevOps CI/CD Pipeline Running Successfully"

@app.route('/health')
def health():
    """Health check endpoint for Kubernetes probes and monitoring."""
    return jsonify({"status": "healthy"})

if __name__ == '__main__':
    # Run the application on all interfaces (0.0.0.0) and port 5000
    app.run(host='0.0.0.0', port=5000)
