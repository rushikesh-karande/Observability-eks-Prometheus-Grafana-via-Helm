# Setup Steps Documentation

## Step 1: Create EKS Cluster

Use eksctl to create cluster with node group.

## Step 2: Install Monitoring

- Add Helm repo
- Install kube-prometheus-stack

## Step 3: Access Grafana

- Use port-forward or LoadBalancer
- Login using secret

## Step 4: Deploy Sample App

- Use nginx deployment
- Scale to observe metrics

## Step 5: Logging Setup

- Install Fluent Bit using Helm
- Attempted integration with CloudWatch
- Observed IAM error

---

## Key Learnings

- Metrics vs logs concept
- Kubernetes observability basics
- IAM impact on services
- Debugging failures and constraints
