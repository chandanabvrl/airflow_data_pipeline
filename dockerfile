FROM apache/airflow:latest

USER root

RUN apt-get update && \
    apt-get install -y git && \
    apt-get clean

USER airflow

# Install provider packages and other dependencies from requirements.txt
COPY requirements.txt /tmp/requirements.txt
RUN pip install -r /tmp/requirements.txt