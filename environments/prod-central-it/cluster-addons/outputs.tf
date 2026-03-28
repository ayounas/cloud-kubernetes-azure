output "new_relic_namespace" {
  description = "Namespace used by the New Relic deployment."
  value       = var.enable_new_relic ? kubernetes_namespace_v1.new_relic[0].metadata[0].name : null
}

output "new_relic_release_name" {
  description = "Helm release name for the New Relic deployment."
  value       = var.enable_new_relic ? helm_release.new_relic[0].name : null
}

output "platform_storage_classes" {
  description = "Platform storage classes created by this root."
  value       = keys(local.platform_storage_classes)
}
