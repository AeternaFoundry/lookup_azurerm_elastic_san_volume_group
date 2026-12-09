variable "elastic_san_volume_group_lookup" {
  description = <<EOT
Map of elastic_san_volume_group_lookup, attributes below
Required:
    - elastic_san_id
    - name
Optional:
    - timeouts (block):
        - read (optional)
EOT

  type = map(object({
    elastic_san_id = string
    name           = string
    timeouts = optional(object({
      read = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.elastic_san_volume_group_lookup : (
        can(regex("^[a-z0-9][a-z0-9_-]{1,61}[a-z0-9]$", v.name))
      )
    ])
    error_message = "[from validate.ElasticSanVolumeGroupName: must match ^[a-z0-9][a-z0-9_-]{1,61}[a-z0-9]$]"
  }
  validation {
    condition = alltrue([
      for k, v in var.elastic_san_volume_group_lookup : (
        !can(regex("^[a-z0-9][a-z0-9_-]{1,61}[a-z0-9]$", v.name))
      )
    ])
    error_message = "[from validate.ElasticSanVolumeGroupName: must not match ^[a-z0-9][a-z0-9_-]{1,61}[a-z0-9]$]"
  }
  # Note: 3 additional provider-side validators are enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

