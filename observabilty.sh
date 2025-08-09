#!/bin/bash

set -euo pipefail

NAMESPACE="observability"

# Helper function to wait for all pods to be ready in a namespace
wait_for_pods_ready() {
  echo "Waiting for all pods in namespace '$NAMESPACE' to be ready..."
  while true; do
    NOT_READY=$(kubectl get pods -n "$NAMESPACE" --no-headers | \
      awk '
        $3 != "Completed" && $3 != "Running" { exit 1 }
        {
          split($2, a, "/")
          if (a[1] != a[2]) exit 1
        }
      ' && echo "ready" || echo "not_ready")

    if [[ "$NOT_READY" == "ready" ]]; then
      echo "✅ All pods in '$NAMESPACE' are ready."
      break
    fi

    echo "⏳ Pods not ready yet. Checking again in 5 seconds..."
    sleep 5
  done
}

wait_for_pods_ready

#1. Create and label Grafana alerting configmaps
echo "Creating and labeling Grafana alerting configmaps..."


kubectl create configmap grafana-dashboards --from-file="dashboards/" -n observability 
kubectl label configmap grafana-dashboards grafana_dashboard="1" -n observability

echo "Creating configmap: grafana-notifications"
kubectl create configmap grafana-notifications --from-file="Notifactions-poilcy/" -n "$NAMESPACE"

echo "Creating configmap: grafana-contacts"
kubectl create configmap grafana-contacts --from-file="Contact_points\contactpoints.json" -n "$NAMESPACE"

echo "Labeling grafana-contacts configmap with grafana_alert=1"
kubectl label configmap grafana-contacts grafana_alert="1" -n "$NAMESPACE"

echo "Labeling grafana-notifications configmap with grafana_alert=1"
kubectl label configmap grafana-notifications grafana_alert="1" -n "$NAMESPACE"

echo "Creating configmap: alertsrules"
kubectl create configmap alertsrules --from-file="Alert_rules" -n "$NAMESPACE"

echo "Labeling alertsrules configmap with grafana_alert=1"
kubectl label configmap alertsrules grafana_alert="1" -n "$NAMESPACE"

echo "✅ All components installed and configured successfully in '$NAMESPACE'."
