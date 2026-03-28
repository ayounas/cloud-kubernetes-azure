locals {
  new_relic_secret_objects = <<-EOT
  array:
    - |
      objectName: ${data.terraform_remote_state.foundation.outputs.new_relic.key_vault_secret_names.license_key}
      objectType: secret
  EOT

  nri_bundle_values = {
    global = {
      cluster                = data.terraform_remote_state.foundation.outputs.aks_name
      customSecretName       = var.new_relic_kubernetes_secret_name
      customSecretLicenseKey = var.new_relic_kubernetes_secret_license_key_field
      serviceAccount = {
        create = false
        name   = data.terraform_remote_state.foundation.outputs.new_relic.service_account_name
      }
      podLabels = {
        "azure.workload.identity/use" = "true"
      }
    }
    kube-state-metrics = {
      enabled = true
    }
    newrelic-infrastructure = {
      enabled = true
    }
    nri-metadata-injection = {
      enabled = true
    }
    nri-kube-events = {
      enabled = true
    }
    newrelic-logging = {
      enabled = false
    }
    nri-prometheus = {
      enabled = false
    }
    nr-ebpf-agent = {
      enabled = false
    }
  }

  platform_storage_classes = var.enable_platform_storage_classes ? {
    managed_premium_zrs = {
      name                = "platform-managed-premium-zrs"
      storage_provisioner = "disk.csi.azure.com"
      reclaim_policy      = "Delete"
      volume_binding_mode = "WaitForFirstConsumer"
      allow_expansion     = true
      parameters = {
        skuName = "Premium_ZRS"
      }
      mount_options = []
    }
    managed_standard_zrs = {
      name                = "platform-managed-standardssd-zrs"
      storage_provisioner = "disk.csi.azure.com"
      reclaim_policy      = "Delete"
      volume_binding_mode = "WaitForFirstConsumer"
      allow_expansion     = true
      parameters = {
        skuName = "StandardSSD_ZRS"
      }
      mount_options = []
    }
    azurefile_premium = {
      name                = "platform-azurefile-premium"
      storage_provisioner = "file.csi.azure.com"
      reclaim_policy      = "Delete"
      volume_binding_mode = "Immediate"
      allow_expansion     = true
      parameters = {
        skuName  = "Premium_LRS"
        protocol = "smb"
      }
      mount_options = []
    }
  } : {}
}

resource "kubernetes_namespace_v1" "new_relic" {
  count = var.enable_new_relic ? 1 : 0

  metadata {
    name = data.terraform_remote_state.foundation.outputs.new_relic.service_account_namespace

    labels = merge({
      "platform.azure/managed-by" = "terraform"
    }, var.new_relic_namespace_labels)
  }
}

resource "kubernetes_service_account_v1" "new_relic" {
  count = var.enable_new_relic ? 1 : 0

  metadata {
    name        = data.terraform_remote_state.foundation.outputs.new_relic.service_account_name
    namespace   = data.terraform_remote_state.foundation.outputs.new_relic.service_account_namespace
    annotations = data.terraform_remote_state.foundation.outputs.new_relic.service_account_annotations
  }

  depends_on = [kubernetes_namespace_v1.new_relic]
}

resource "kubernetes_manifest" "new_relic_secret_provider_class" {
  count = var.enable_new_relic ? 1 : 0

  manifest = {
    apiVersion = "secrets-store.csi.x-k8s.io/v1"
    kind       = "SecretProviderClass"
    metadata = {
      name      = "newrelic-azure-key-vault"
      namespace = data.terraform_remote_state.foundation.outputs.new_relic.service_account_namespace
    }
    spec = {
      provider = "azure"
      secretObjects = [
        {
          secretName = var.new_relic_kubernetes_secret_name
          type       = "Opaque"
          data = [
            {
              objectName = data.terraform_remote_state.foundation.outputs.new_relic.key_vault_secret_names.license_key
              key        = var.new_relic_kubernetes_secret_license_key_field
            },
          ]
        },
      ]
      parameters = {
        usePodIdentity       = "false"
        useVMManagedIdentity = "false"
        clientID             = data.terraform_remote_state.foundation.outputs.new_relic.managed_identity_client_id
        keyvaultName         = data.terraform_remote_state.foundation.outputs.key_vault.name
        tenantId             = var.tenant_id
        objects              = local.new_relic_secret_objects
      }
    }
  }

  depends_on = [kubernetes_service_account_v1.new_relic]
}

resource "kubernetes_job_v1" "new_relic_secret_sync" {
  count = var.enable_new_relic ? 1 : 0

  metadata {
    name      = "newrelic-secret-sync"
    namespace = data.terraform_remote_state.foundation.outputs.new_relic.service_account_namespace
  }

  spec {
    backoff_limit              = 0
    ttl_seconds_after_finished = 300

    template {
      metadata {
        labels = {
          "azure.workload.identity/use" = "true"
        }
      }

      spec {
        service_account_name = data.terraform_remote_state.foundation.outputs.new_relic.service_account_name
        restart_policy       = "Never"

        container {
          name              = "sync"
          image             = var.new_relic_secret_sync_bootstrap_image
          image_pull_policy = var.new_relic_secret_sync_bootstrap_image_pull_policy
          command           = ["/bin/sh", "-c", "test -f /mnt/secrets-store/${data.terraform_remote_state.foundation.outputs.new_relic.key_vault_secret_names.license_key} && sleep 5"]

          volume_mount {
            name       = "secrets-store"
            mount_path = "/mnt/secrets-store"
            read_only  = true
          }
        }

        volume {
          name = "secrets-store"

          csi {
            driver    = "secrets-store.csi.k8s.io"
            read_only = true

            volume_attributes = {
              secretProviderClass = "newrelic-azure-key-vault"
            }
          }
        }
      }
    }
  }

  depends_on = [kubernetes_manifest.new_relic_secret_provider_class]
}

resource "helm_release" "new_relic" {
  count = var.enable_new_relic ? 1 : 0

  name             = var.new_relic_release_name
  repository       = "https://helm-charts.newrelic.com"
  chart            = "nri-bundle"
  namespace        = data.terraform_remote_state.foundation.outputs.new_relic.service_account_namespace
  create_namespace = false
  atomic           = true
  cleanup_on_fail  = true
  wait             = true
  timeout          = 900

  values = [yamlencode(local.nri_bundle_values)]

  depends_on = [
    kubernetes_job_v1.new_relic_secret_sync,
  ]
}

resource "kubernetes_storage_class_v1" "platform" {
  for_each = local.platform_storage_classes

  metadata {
    name = each.value.name

    annotations = {
      "storageclass.kubernetes.io/is-default-class" = "false"
    }
  }

  storage_provisioner    = each.value.storage_provisioner
  reclaim_policy         = each.value.reclaim_policy
  volume_binding_mode    = each.value.volume_binding_mode
  allow_volume_expansion = each.value.allow_expansion
  parameters             = each.value.parameters
  mount_options          = each.value.mount_options
}

resource "kubernetes_manifest" "platform_snapshot_class" {
  count = var.enable_platform_storage_classes ? 1 : 0

  manifest = {
    apiVersion = "snapshot.storage.k8s.io/v1"
    kind       = "VolumeSnapshotClass"
    metadata = {
      name = "platform-azure-disk-snapshots"
    }
    driver         = "disk.csi.azure.com"
    deletionPolicy = "Delete"
  }
}
