# Architecture Documentation

## Overview

This project implements a simple observability platform on AWS EKS.
The focus is on understanding how metrics and logging work together in a Kubernetes environment.

---

## Metrics Flow

Kubernetes Cluster → Prometheus → Grafana

- Applications expose metrics
- Prometheus scrapes metrics periodically
- Grafana visualizes data using dashboards

---

## Logs Flow

Kubernetes → Fluent Bit → CloudWatch

- Pods generate logs
- Fluent Bit collects logs from containers
- Logs are forwarded to CloudWatch (conceptually)

---

## Note

CloudWatch integration faced IAM restrictions in sandbox, but the log pipeline was successfully validated via Fluent Bit logs.

---

## ELK (Attempted)

- Elasticsearch deployment attempted
- Failed due to resource constraints
- Learned about storage and memory requirements

---

