variable "quicksight_namespaces" {
  description = <<EOT
Map of quicksight_namespaces, attributes below
Required:
    - namespace
Optional:
    - aws_account_id
    - identity_store
    - region
    - tags
    - timeouts (block):
        - create (optional)
        - delete (optional)
EOT

  type = map(object({
    namespace      = string
    aws_account_id = optional(string)
    identity_store = optional(string)
    region         = optional(string)
    tags           = optional(map(string))
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
    }))
  }))
}

