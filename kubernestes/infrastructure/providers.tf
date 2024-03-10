terraform {
  required_version = ">=1.6.2"

  required_providers {
    helm = {
      source  = "hashicorp/helm"
      version = "2.11.0"
    }
  }
}

provider "helm" {
  kubernetes {
    config_path = "../../ansible/k8s-resource/config"
  }
}

provider "kubernetes" {
  config_path = "../../ansible/k8s-resource/config"
}