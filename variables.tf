variable "prefix" {
  description = "Prefix used for all resource names; keep it short and unique per subscription."
  type        = string
  default     = "azurewinpy"
}

variable "location" {
  description = "Azure region where resources will be created."
  type        = string
  default     = "eastus"
}

variable "environment" {
  description = "Environment tag applied to resources."
  type        = string
  default     = "dev"
}

variable "admin_username" {
  description = "Local administrator username for the Windows VM. Avoid reserved names like admin or administrator."
  type        = string
  default     = "azdevadmin"
}

variable "admin_password" {
  description = "Optional password for the administrator account. Leave null to auto-generate a secure password."
  type        = string
  default     = null
  sensitive   = true
}

variable "vm_size" {
  description = "Azure VM size for the Windows workstation."
  type        = string
  default     = "Standard_D4s_v5"
}

variable "os_disk_type" {
  description = "Managed disk storage tier for the OS disk."
  type        = string
  default     = "Premium_LRS"
}

variable "os_disk_size_gb" {
  description = "Size of the OS disk in GB."
  type        = number
  default     = 128
}

variable "address_space" {
  description = "CIDR blocks for the virtual network."
  type        = list(string)
  default     = ["10.30.0.0/16"]
}

variable "subnet_prefix" {
  description = "CIDR block for the workstation subnet."
  type        = string
  default     = "10.30.1.0/24"
}

variable "rdp_source_address_prefix" {
  description = "CIDR or IP allowed to initiate RDP connections. Use '*' to allow from anywhere (not recommended for production)."
  type        = string
  default     = "*"
}

variable "public_ip_dns_label" {
  description = "Optional unique DNS label for the public IP. Set to null to skip DNS registration."
  type        = string
  default     = null
}

variable "enable_automatic_updates" {
  description = "Enable automatic Windows Updates on the VM."
  type        = bool
  default     = true
}

variable "timezone" {
  description = "Windows timezone configuration applied to the VM."
  type        = string
  default     = "UTC"
}

variable "image_publisher" {
  description = "Publisher of the Azure Marketplace image used for the workstation."
  type        = string
  default     = "MicrosoftWindowsDesktop"
}

variable "image_offer" {
  description = "Offer of the Azure Marketplace image."
  type        = string
  default     = "windows-11"
}

variable "image_sku" {
  description = "SKU of the Marketplace image."
  type        = string
  default     = "win11-23h2-pro"
}

variable "image_version" {
  description = "Image version to deploy. Use 'latest' to always deploy the newest patch."
  type        = string
  default     = "latest"
}

variable "extra_tags" {
  description = "Additional tags to merge onto all resources."
  type        = map(string)
  default     = {}
}
