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
git clone https://github.com/venk404/Grafana-Dashboards-Alerts.git
cd Grafana-Dashboards-Alerts/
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

All the expectations have been met for **Milestone 11**:

- ✅ Grafana dashboards configured for monitoring:  
  - DB metrics  
  - Application error logs  
  - Node metrics  
  - Kube-state metrics  
  - Blackbox metrics (endpoints uptime, latency, etc.)  
- ✅ Alerts created for the following scenarios:  
  - High Disk & CPU utilization  
  - Spike in error rate over the last 10 minutes  
  - Increased p90, p95, and p99 latency  
  - Increased number of requests  
  - Restart of DB, HashiCorp Vault, and ArgoCD servers  
- ✅ Alerts configured to post descriptive messages to a Slack channel.  
- ✅ Complete observability setup ensures proactive monitoring and timely alerting for system health.  


![Deploy Observailty Stack](https://www.notion.so/image/https%3A%2F%2Fprod-files-secure.s3.us-west-2.amazonaws.com%2F9ce3a364-243d-4bf8-803e-331bbc517340%2F9c32853f-89c0-424e-8b04-f7bc12c6d12b%2Fobs-k8s-deployment.drawio.png?table=block&id=50b472ac-1b05-4f82-830f-e3bf1efc7719&cache=v2)

