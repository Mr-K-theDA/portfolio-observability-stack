variable "aws_region" {
  description = "The AWS region where the EKS cluster resides"
  type        = string
  default     = "us-east-1"
}

variable "cluster_name" {
  description = "The name of the EKS cluster to deploy the observability stack into"
  type        = string
  default     = "portfolio-cluster"
}

variable "observability_namespace" {
  description = "The Kubernetes namespace to deploy all observability tools"
  type        = string
  default     = "observability"
}

variable "grafana_admin_password" {
  description = "Admin password for the Grafana UI"
  type        = string
  sensitive   = true
  default     = "prom-operator" # In production, pass this securely via TF_VAR or secrets manager
}

variable "prometheus_retention" {
  description = "How long to retain Prometheus metrics"
  type        = string
  default     = "10d"
}
