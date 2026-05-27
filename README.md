# Observability Platform on AWS EKS

## Overview

This project is a simple observability setup built on AWS EKS to understand how monitoring and logging work in a real Kubernetes environment.

The goal was not to overcomplicate things, but to build a working system where I could actually see metrics, attempt logging, and debug real issues.

The platform includes:
- Prometheus for metrics collection
- Grafana for visualization
- Fluent Bit for log forwarding
- CloudWatch (intended logging destination)

---

## Architecture

```
                EKS Cluster
         /         |            Applications   Metrics     Logs
        |           |           |
     Pods    → Prometheus   → Fluent Bit
                        |
                     Grafana
                        |
                CloudWatch (Blocked by IAM)
```

---

## Tech Stack

- AWS EKS (Kubernetes)
- Prometheus
- Grafana
- Fluent Bit
- AWS CloudWatch

---

## Setup Steps

📸 Screenshots:
```
![Setup](./screenshots/setup/setup.png)
```

---

### 1. Create EKS Cluster

```
eksctl create cluster --name observability-cluster --region us-east-1 --nodegroup-name observability-nodes --node-type t3.medium --nodes 2
```

📸 Screenshot:
```
![EKS Cluster Created](./screenshots/eks/eks-cluster-created.png)

![Kubectl Pods](./screenshots/eks/kubectl-get-pods.png)
```

---

### 2. Install Prometheus + Grafana

```
helm repo add prometheus-community https://prometheus-community.github.io/helm-charts
helm repo update

kubectl create namespace monitoring

helm install observability prometheus-community/kube-prometheus-stack --namespace monitoring
```

📸 Screenshots:
```
![Grafana Dashboard](./screenshots/grafana/grafana-dashboard.png)
![CPU Metrics](./screenshots/grafana/cpu-check.png)
```

---

### 3. Access Grafana

```
kubectl port-forward svc/observability-grafana 3000:80 -n monitoring
```

Password:
```
kubectl get secret observability-grafana -n monitoring -o jsonpath="{.data.admin-password}" | base64 --decode
```

📸 Screenshot:
```
![Grafana Dashboard](./screenshots/grafana/grafana-dashboard.png)
```

---

### 4. Deploy Sample Application

```
kubectl create deployment nginx --image=nginx
kubectl scale deployment nginx --replicas=5
```

Used this to generate load and observe metrics in Grafana.

📸 Screenshot:
```
![Scale Up](./screenshots/grafana/scale-up.png)
![CPU Metrics 2](./screenshots/grafana/cpu-check-2.png)
```

---

### 5. Logging Setup (Fluent Bit)

```
helm repo add aws https://aws.github.io/eks-charts
helm repo update

kubectl create namespace amazon-cloudwatch

helm install aws-for-fluent-bit aws/aws-for-fluent-bit --namespace amazon-cloudwatch --set cloudWatch.enabled=true --set cloudWatch.region=us-east-1
```

📸 Screenshots:
```
![Fluent Bit Pods](./screenshots/logs/fluentbit-pods.png)

```

---

## Logging Limitation (Important)

Logs did not reach CloudWatch due to IAM restrictions in the sandbox.

Observed error:

```
AccessDeniedException: logs:CreateLogGroup
```

This helped in understanding how IAM roles affect Kubernetes integrations.

---

## Kubernetes Logs Verification

To confirm logs are being generated:

```
kubectl logs nginx-pod
```

📸 Screenshot:
```

![Pod Logs 1](./screenshots/logs/pod-logs-1.png)
![Pod Logs 2](./screenshots/logs/pod-logs-2.png)

```

---

## Key Learnings

- Difference between metrics and logs
- How Prometheus collects metrics
- How Grafana visualizes data
- How log pipelines work in Kubernetes
- Importance of IAM roles in AWS logging
- Debugging real-world issues (not just setup)

---

## Debugging Approach (Real Scenario)

If application performance is degraded:

1. Check Grafana dashboards for CPU/memory spikes
2. Identify affected pod
3. Check logs (CloudWatch / kubectl logs)
4. Correlate logs with metrics
5. Identify root cause

---

## Future Improvements

- Fix IAM roles to enable CloudWatch logging
- Add ELK stack for advanced log analysis
- Automate setup using Terraform

---

## Summary

This project gave me hands-on experience with Kubernetes observability.

Instead of just installing tools, I focused on:
- Understanding system behavior
- Debugging issues
- Keeping the setup simple and explainable
