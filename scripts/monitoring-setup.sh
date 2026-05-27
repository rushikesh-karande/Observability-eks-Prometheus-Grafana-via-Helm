#!/bin/bash

helm repo add prometheus-community https://prometheus-community.github.io/helm-charts
helm repo update

kubectl create namespace monitoring

helm install observability prometheus-community/kube-prometheus-stack \
--namespace monitoring