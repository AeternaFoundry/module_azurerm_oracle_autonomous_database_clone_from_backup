variable "oracle_autonomous_database_clone_from_backups" {
  description = <<EOT
Map of oracle_autonomous_database_clone_from_backups, attributes below
Required:
    - admin_password (or both of the two fields below)
    - admin_password_key_vault_id (with admin_password_key_vault_secret_name, reads admin_password from Key Vault instead)
    - admin_password_key_vault_secret_name (with admin_password_key_vault_id, reads admin_password from Key Vault instead)
    - auto_scaling_enabled
    - auto_scaling_for_storage_enabled
    - backup_retention_period_in_days
    - character_set
    - clone_type
    - compute_count
    - compute_model
    - data_storage_size_in_tb
    - database_version
    - database_workload
    - display_name
    - license_model
    - location
    - mtls_connection_required
    - name
    - national_character_set
    - resource_group_name
    - source_autonomous_database_id
Optional:
    - allowed_ip_addresses
    - backup_timestamp
    - customer_contacts
    - subnet_id
    - tags
    - virtual_network_id
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
EOT

  type = map(object({
    admin_password                       = optional(string)
    admin_password_key_vault_id          = optional(string)
    admin_password_key_vault_secret_name = optional(string)
    auto_scaling_enabled                 = bool
    auto_scaling_for_storage_enabled     = bool
    backup_retention_period_in_days      = number
    character_set                        = string
    clone_type                           = string
    compute_count                        = number
    compute_model                        = string
    data_storage_size_in_tb              = number
    database_version                     = string
    database_workload                    = string
    display_name                         = string
    license_model                        = string
    location                             = string
    mtls_connection_required             = bool
    name                                 = string
    national_character_set               = string
    resource_group_name                  = string
    source_autonomous_database_id        = string
    allowed_ip_addresses                 = optional(set(string))
    backup_timestamp                     = optional(string)
    customer_contacts                    = optional(list(string))
    subnet_id                            = optional(string)
    tags                                 = optional(map(string))
    virtual_network_id                   = optional(string)
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.oracle_autonomous_database_clone_from_backups : (
        v.admin_password != null || (v.admin_password_key_vault_id != null && v.admin_password_key_vault_secret_name != null)
      )
    ])
    error_message = "must set admin_password, or both admin_password_key_vault_id and admin_password_key_vault_secret_name"
  }
  validation {
    condition = alltrue([
      for k, v in var.oracle_autonomous_database_clone_from_backups : (
        (v.admin_password_key_vault_id == null) == (v.admin_password_key_vault_secret_name == null)
      )
    ])
    error_message = "must set both admin_password_key_vault_id and admin_password_key_vault_secret_name, or neither"
  }
  validation {
    condition = alltrue([
      for k, v in var.oracle_autonomous_database_clone_from_backups : (
        (can(regex("^\\p{L}", v.name))) && (can(regex("^[\\p{L}\\p{N}]*$", v.name))) && (length(v.name) >= 0 && length(v.name) <= 30)
      )
    ])
    error_message = "all of: must start with a letter; must contain only letters and numbers; must be between 0 and 30 characters"
  }
  validation {
    condition = alltrue([
      for k, v in var.oracle_autonomous_database_clone_from_backups : (
        length(v.resource_group_name) <= 90
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) > 90]"
  }
  validation {
    condition = alltrue([
      for k, v in var.oracle_autonomous_database_clone_from_backups : (
        !endswith(v.resource_group_name, ".")
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must not end with \".\"]"
  }
  validation {
    condition = alltrue([
      for k, v in var.oracle_autonomous_database_clone_from_backups : (
        length(v.resource_group_name) != 0
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) == 0]"
  }
  validation {
    condition = alltrue([
      for k, v in var.oracle_autonomous_database_clone_from_backups : (
        can(regex("^[-\\w._()]+$", v.resource_group_name))
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must match ^[-\\w._()]+$]"
  }
  validation {
    condition = alltrue([
      for k, v in var.oracle_autonomous_database_clone_from_backups : (
        length(trimspace(v.location)) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.oracle_autonomous_database_clone_from_backups : (
        contains(["Full", "Metadata"], v.clone_type)
      )
    ])
    error_message = "must be one of: \"Full\", \"Metadata\""
  }
  validation {
    condition = alltrue([
      for k, v in var.oracle_autonomous_database_clone_from_backups : (
        v.backup_retention_period_in_days >= 1 && v.backup_retention_period_in_days <= 60
      )
    ])
    error_message = "must be between 1 and 60"
  }
  validation {
    condition = alltrue([
      for k, v in var.oracle_autonomous_database_clone_from_backups : (
        length(v.character_set) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.oracle_autonomous_database_clone_from_backups : (
        v.compute_count >= 2.0 && v.compute_count <= 512.0
      )
    ])
    error_message = "must be between 2.0 and 512.0"
  }
  validation {
    condition = alltrue([
      for k, v in var.oracle_autonomous_database_clone_from_backups : (
        v.data_storage_size_in_tb >= 1 && v.data_storage_size_in_tb <= 384
      )
    ])
    error_message = "must be between 1 and 384"
  }
  validation {
    condition = alltrue([
      for k, v in var.oracle_autonomous_database_clone_from_backups : (
        length(v.database_version) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.oracle_autonomous_database_clone_from_backups : (
        contains(["AJD", "APEX", "DW", "OLTP"], v.database_workload)
      )
    ])
    error_message = "must be one of: \"AJD\", \"APEX\", \"DW\", \"OLTP\""
  }
  validation {
    condition = alltrue([
      for k, v in var.oracle_autonomous_database_clone_from_backups : (
        length(v.display_name) >= 1 && length(v.display_name) <= 255
      )
    ])
    error_message = "must be between 1 and 255 characters"
  }
  validation {
    condition = alltrue([
      for k, v in var.oracle_autonomous_database_clone_from_backups : (
        contains(["BringYourOwnLicense", "LicenseIncluded"], v.license_model)
      )
    ])
    error_message = "must be one of: \"BringYourOwnLicense\", \"LicenseIncluded\""
  }
  validation {
    condition = alltrue([
      for k, v in var.oracle_autonomous_database_clone_from_backups : (
        length(v.national_character_set) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.oracle_autonomous_database_clone_from_backups : (
        v.tags == null || (length(v.tags) <= 50)
      )
    ])
    error_message = "[from tags.Validate: invalid when len(value) > 50]"
  }
  # Note: 17 additional provider-side validators are enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

