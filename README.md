🚀 Fintech Observability & CI/CD Pipeline (PhonePe API Simulation)
📌 Project Overview
This project demonstrates a production-ready DevOps ecosystem for a high-frequency Fintech API. I engineered a self-healing infrastructure that monitors transaction success rates in real-time and automates the entire delivery pipeline using modern CI/CD practices.

🛠️ Tech Stack
Infrastructure: Terraform, Docker, Docker Compose

Monitoring: Prometheus, Grafana (PromQL)

CI/CD: GitHub Actions, Docker Hub

Alerting: Discord Webhooks

Backend: Python (Flask), MariaDB

🏗️ Architecture Design
The system follows a microservices architecture orchestrated via Docker networking:

PhonePe API: Python service with custom Prometheus instrumentation.

MariaDB: Database for persistent transaction logging.

Prometheus: Scrapes business and system metrics every 15s.

Grafana: Real-time visualization of Transaction Throughput (TPS).

GitHub Actions: Automated CI/CD pipeline for image building and registry management.

⚡ Key Engineering Features
Infrastructure as Code (IaC): 100% automated environment setup using Terraform, ensuring zero configuration drift.

Proactive SRE Alerting: Integrated Discord Webhooks with Grafana alert rules to notify the NOC team instantly if transaction rates drop below thresholds.

Automated CI/CD: Implemented a GitHub Actions workflow to automate Docker image tagging and pushing to Docker Hub on every git push.

Observability: Designed custom dashboards to track business-critical metrics (TPS) rather than just system metrics (CPU/RAM).

## 🚦 How to Run
1.  **Clone the repository:**
    ```bash
    git clone [https://github.com/harshitasoni040-ajh/devops-end-to-end.git](https://github.com/harshitasoni040-ajh/devops-end-to-end.git)
    cd devops-end-to-end
    ```
2.  **Deploy the entire stack:**
    *(Make sure you have Terraform and Docker installed)*
    ```bash
    terraform init
    terraform apply -auto-approve
    ```
3.  **View the Live Dashboard:**
    Open your browser and go to `http://localhost:3000`. 
    *Login: admin / admin*
