from flask import Flask
import mysql.connector
from prometheus_client import Counter, generate_latest, CollectorRegistry, CONTENT_TYPE_LATEST

app = Flask(__name__)

# 1. Setup Metrics
registry = CollectorRegistry()
transaction_counter = Counter('phonepe_transactions_total', 'Total Payment Transactions', registry=registry)

# 2. Metrics Endpoint (The one Prometheus hits)
@app.route('/metrics')
def metrics():
    data = generate_latest(registry)
    return data, 200, {'Content-Type': CONTENT_TYPE_LATEST}

# 3. Main Route
@app.route('/')
def home():
    transaction_counter.inc() # Increment the count every time someone hits the home page
    return "<h1>PhonePe API is Live!</h1><p>Monitoring is active.</p>"

if __name__ == '__main__':
    app.run(host='0.0.0.0', port=80)