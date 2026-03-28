output "names" {
  description = "Selected resource names derived from the official Azure naming module."
  value       = local.names
}

output "official_outputs" {
  description = "Full official Azure naming module outputs for callers that need resource-specific slugs or regex metadata."
  value       = module.official
}
