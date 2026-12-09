# Variables with default values or values specified in an {env}.tfvars file

variable "location" {
  default = "UK South"
}

variable "common_tags" {
  type = map(string)
}

# Database

variable "db_storage_mb" {
  default = "32768"
}

variable "component" {
  default = "service"
}

variable "db_version" {
  default = 16
}

variable "sa_account_kind" {
  type        = string
  default     = "StorageV2"
  description = "Defines the Kind of account. Valid options are Storage, StorageV2 and BlobStorage. Changing this forces a new resource to be created. Defaults to BlobStorage."

  validation {
    condition     = can(regex("^(Storage|StorageV2|BlobStorage)$", var.sa_account_kind))
    error_message = "Invalid input, options: \"Storage\", \"StorageV2\", \"BlobStorage\"."
  }
}

variable "sa_account_tier" {
  type        = string
  default     = "Standard"
  description = "Defines the Tier to use for this storage account. Valid options are Standard and Premium. Changing this forces a new resource to be created. Defaults to Standard."

  validation {
    condition     = can(regex("^(Standard|Premium)$", var.sa_account_tier))
    error_message = "Invalid input, options: \"Standard\", \"Premium\"."
  }
}

variable "sa_account_replication_type" {
  type        = string
  default     = "GRS"
  description = "Defines the type of replication to use for this storage account. Valid options are LRS, GRS, RAGRS and ZRS. Defaults to RAGRS."

  validation {
    condition     = can(regex("^(LRS|GRS|RAGRS|ZRS)$", var.sa_account_replication_type))
    error_message = "Invalid input, options: \"LRS\", \"GRS\", \"RAGRS\", \"ZRS\"."
  }
}

variable "business_area" {
  type    = string
  default = "cft"
}

variable "admin_user_object_id" {
  default = "tax_tribunals_postgresql_user"
}

# provided by the Jenkins library, ADO users will need to specify this

variable "aks_subscription_id" {}

# Keyvault

variable "product_group_name" {
  default = "dcd_group_pet_v2"
}

variable "family" {
  default     = "C"
  description = "The SKU family/pricing group to use. Valid values are `C` (for Basic/Standard SKU family) and `P` (for Premium). Use P for higher availability, but beware it costs a lot more."
}

variable "sku_name" {
  default     = "Basic"
  description = "The SKU of Redis to use. Possible values are `Basic`, `Standard` and `Premium`."
}

variable "capacity" {
  default     = "1"
  description = "The size of the Redis cache to deploy. Valid values are 1, 2, 3, 4, 5"
}

variable "maxfragmentationmemory_reserved" {
  default = "642"
}

variable "maxmemory_delta" {
  default = "642"
}

variable "maxmemory_reserved" {
  default = "642"
}

variable "mgmt_subscription_id" {}

variable "private_dns_subscription_id" {
  description = "Subscription ID hosting the privatelink.redis.azure.net DNS zone in core-infra-intsvc-rg."
  type        = string
  default     = "1baf5470-1c3e-40d3-a6f7-74bfbce4b348"
}

variable "postgres_pitr" {
  description = "PostgreSQL point-in-time restore settings for one environment, including the restore server SKU. Set to null to disable creation."
  type = object({
    env               = string
    name              = string
    restore_time      = string
    sku_name          = optional(string, "GP_Standard_D2s_v3")
    import_object_ids = optional(map(string), {})
  })
  default = null
}

variable "postgres_use_pitr" {
  description = "Switch PostgreSQL host, instance ID and username secrets to the validated restore."
  type        = bool
  default     = false
}

variable "service_criticality" {
  description = "Production service criticality rating from 1 to 5."
  type        = number
  default     = 1
}
