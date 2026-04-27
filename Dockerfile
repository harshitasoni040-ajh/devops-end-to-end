FROM python:3.9-slim
# CRITICAL: Added prometheus_client here
RUN pip install flask mysql-connector-python prometheus_client
WORKDIR /app
COPY app.py .
CMD ["python", "app.py"]