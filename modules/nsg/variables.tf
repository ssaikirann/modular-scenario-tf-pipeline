variable "name" {
  description = "The name of the Network Security Group"
  type        = string
}

variable "location" {
  description = "The Azure region where the NSG will be created"
  type        = string
}

variable "resource_group_name" {
  description = "The name of the Resource Group"
  type        = string
}

variable "associate_subnet" {
  description = "Whether to associate the NSG with a subnet"
  type        = bool
  default     = false
}

variable "subnet_id" {
  description = "The ID of the subnet to associate with the NSG"
  type        = string
  default     = null
}

variable "tags" {
  description = "Tags to apply to the NSG"
  type        = map(string)
  default     = {}
}

variable "security_rules" {
  description = "Map of NSG security rules"
  type = map(object({
    priority                   = number
    direction                  = string # "Inbound" or "Outbound"
    access                     = string # "Allow" or "Deny"
    protocol                   = string # "Tcp", "Udp", or "*"
    destination_port_range     = string
    source_address_prefix      = optional(string, "*")
    destination_address_prefix = optional(string, "*")
  }))
  default = {}
}

variable "associate_nic" {
  type    = bool
  default = false
}

variable "network_interface_id" {
  type    = string
  default = null
}
