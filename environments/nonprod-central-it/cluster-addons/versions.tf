terraform {
  required_version = ">= 1.9.0"

  backend "azurerm" {}

  required_providers {
    azurerm = {
      source = "hashicorp/azurerm"
    }
    kubernetes = {
      source = "hashicorp/kubernetes"
    }
    helm = {
      source = "hashicorp/helm"
    }
  }
}

provider "azurerm" {
  features {}

  subscription_id = var.subscription_id
  tenant_id       = var.tenant_id
}

data "terraform_remote_state" "foundation" {
  backend = "azurerm"

  config = {
    resource_group_name  = var.foundation_state_resource_group_name
    storage_account_name = var.foundation_state_storage_account_name
    container_name       = var.foundation_state_container_name
    key                  = var.foundation_state_key
    use_azuread_auth     = true
  }
}

provider "kubernetes" {
  host                   = data.terraform_remote_state.foundation.outputs.kube_config.host
  cluster_ca_certificate = base64decode(data.terraform_remote_state.foundation.outputs.kube_config.cluster_ca_certificate)

  exec {
    api_version = "client.authentication.k8s.io/v1beta1"
    command     = "kubelogin"
    args        = ["get-token", "--login", "azurecli", "--server-id", var.aks_aad_server_app_id, "--tenant-id", var.tenant_id]
  }
}

provider "helm" {
  kubernetes {
    host                   = data.terraform_remote_state.foundation.outputs.kube_config.host
    cluster_ca_certificate = base64decode(data.terraform_remote_state.foundation.outputs.kube_config.cluster_ca_certificate)

    exec {
      api_version = "client.authentication.k8s.io/v1beta1"
      command     = "kubelogin"
      args        = ["get-token", "--login", "azurecli", "--server-id", var.aks_aad_server_app_id, "--tenant-id", var.tenant_id]
    }
  }
}
