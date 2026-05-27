#!/bin/bash

eksctl create cluster \
--name observability-cluster \
--region us-east-1 \
--nodegroup-name observability-nodes \
--node-type t3.medium \
--nodes 2
``