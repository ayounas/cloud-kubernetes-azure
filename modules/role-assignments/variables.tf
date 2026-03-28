variable "assignments" {
  description = "Map of least-privilege role assignments. Each caller should document every entry inline so the grant rationale stays close to the scope definition."
  type = map(object({
    principal_id          = string
    principal_description = string
    role_definition_name  = string
    scope                 = string
    rationale             = string
    condition             = optional(string)
    condition_version     = optional(string)
  }))
  default = {}
}
