# Create a namespace for observability tools
resource "kubernetes_namespace" "observability" {
  metadata {
    name = var.observability_namespace
  }
}

# ------------------------------------------------------------------------------
# Kube-Prometheus-Stack (Prometheus, Grafana, Alertmanager)
# ------------------------------------------------------------------------------
resource "helm_release" "kube_prometheus_stack" {
  name       = "prometheus"
  repository = "https://prometheus-community.github.io/helm-charts"
  chart      = "kube-prometheus-stack"
  version    = "61.0.0" # Always pin versions in production
  namespace  = kubernetes_namespace.observability.metadata[0].name

  # Pass custom values from YAML file
  values = [
    file("${path.module}/values/prometheus-values.yaml")
  ]

  # Inject dynamic variables (like passwords) directly
  set {
    name  = "grafana.adminPassword"
    value = var.grafana_admin_password
  }

  set {
    name  = "prometheus.prometheusSpec.retention"
    value = var.prometheus_retention
  }

  depends_on = [kubernetes_namespace.observability]
}

# ------------------------------------------------------------------------------
# Loki (Log Aggregation Database)
# ------------------------------------------------------------------------------
resource "helm_release" "loki" {
  name       = "loki"
  repository = "https://grafana.github.io/helm-charts"
  chart      = "loki-stack"
  version    = "2.10.2"
  namespace  = kubernetes_namespace.observability.metadata[0].name

  values = [
    file("${path.module}/values/loki-values.yaml")
  ]

  depends_on = [kubernetes_namespace.observability]
}
