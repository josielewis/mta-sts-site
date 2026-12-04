variable "environment" {
  type = string
  validation {
    condition     = contains(["dev", "prd"], var.environment)
    error_message = "environment must be dev or prd."
  }
}

variable "location" {
  type    = string
  default = "uksouth"
}

variable "storage_account_name" {
  type        = string
  description = "Globally unique, 3-24 lowercase letters and numbers."
}
