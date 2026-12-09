variable "backup_vaults" {
  description = <<EOT
Map of backup_vaults, attributes below
Required:
    - name
Optional:
    - force_destroy
    - kms_key_arn
    - region
    - tags
    - tags_all
    - timeouts (block):
        - delete (optional)
EOT

  type = map(object({
    name          = string
    force_destroy = optional(bool)
    kms_key_arn   = optional(string)
    region        = optional(string)
    tags          = optional(map(string))
    tags_all      = optional(map(string))
    timeouts = optional(object({
      delete = optional(string)
    }))
  }))
  # Note: 2 additional provider-side validators are enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

