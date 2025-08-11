# SRE Project - Configuring Grafana Dashboards and Alert Rules

## Problem Statement
We need to configure Grafana dashboards for simplified system observability and set up alerts. In case of an alert, a message should be posted in a designated Slack channel.

## Prerequisites
- Docker
- Kind
- Kubectl
- Helm
- Kubernetes cluster
- PLG stack
- Prometheus
- Blackbox Exportor

## Installation Guide

### 1. Clone the Repository
```bash
git clone https://github.com/venk404/Assignment-11.git
cd "Assignment 11"
```

## Setup Commands

### Run the Setup Script for avoiding manually setup.
The bash script `observability.sh` will setup the alert rules, dashboards, contact points and notification policy using the following commands:

```bash
./observability.sh
```

### 1. Create Grafana Dashboards ConfigMap
```bash
kubectl create configmap grafana-dashboards --from-file="Dashboards" -n observability
kubectl label configmap grafana-dashboards grafana_dashboard="1" -n observability
```

### 2. Create Grafana Notifications and Contact Points ConfigMap
```bash
kubectl create configmap grafana-notifications --from-file="Notifactions-poilcy" -n observability
kubectl create configmap grafana-contacts --from-file="Contact_points" -n observability
```

### 3. Label the Configmap
```bash
kubectl label configmap grafana-notifications grafana_alert="1" -n observability
kubectl label configmap grafana-contacts grafana_alert="1" -n observability
```

### 4. Create Alert Rules ConfigMap
```bash
kubectl create configmap alertsrules --from-file="Alert_rules/" -n observability
kubectl label configmap alertsrules grafana_alert="1" -n observability
```

## Conclusion
This stack provides complete visibility into system performance and health across your Kubernetes environment.

![Deploy Observailty Stack](https://www.notion.so/image/https%3A%2F%2Fprod-files-secure.s3.us-west-2.amazonaws.com%2F9ce3a364-243d-4bf8-803e-331bbc517340%2F9c32853f-89c0-424e-8b04-f7bc12c6d12b%2Fobs-k8s-deployment.drawio.png?table=block&id=50b472ac-1b05-4f82-830f-e3bf1efc7719&cache=v2)
