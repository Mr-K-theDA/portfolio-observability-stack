output "observability_namespace" {
  description = "The namespace where the observability stack is deployed"
  value       = kubernetes_namespace.observability.metadata[0].name
}

output "grafana_url" {
  description = "Instruction on how to access Grafana locally"
  value       = "kubectl port-forward svc/prometheus-grafana 8080:80 -n ${var.observability_namespace}"
}

output "grafana_admin_user" {
  description = "Default Grafana admin username"
  value       = "admin"
}

output "grafana_admin_password" {
  description = "Grafana admin password"
  value       = var.grafana_admin_password
  sensitive   = true
}

output "prometheus_url" {
  description = "Instruction on how to access Prometheus locally"
  value       = "kubectl port-forward svc/prometheus-kube-prometheus-prometheus 9090:9090 -n ${var.observability_namespace}"
}
