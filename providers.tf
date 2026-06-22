provider "aws" {
  region = var.aws_region
}

# In a real environment, you would use a data source to pull cluster auth details.
# Here we mock it for validation purposes, assuming the user has `~/.kube/config`.
provider "kubernetes" {
  config_path = "~/.kube/config"
}

provider "helm" {
  kubernetes {
    config_path = "~/.kube/config"
  }
}
