variable "vpc_config" {
  description = "To get CIDR and Name of VPC from users"
  type = object({
    cidr_block = string
    name = string
  })

  validation {
    condition = can(cidrnetmask(var.vpc_config.cidr_block))
    error_message = "This is not proper CIDR Format. ${var.vpc_config.cidr_block}"
  }
}

variable "subnet_config" {
  description = "Please provide cidr block and avzone for subnet"
 #Here sunets value comes as sub1={cidr=?, az=?}, sub2={}...subn={}
  type = map(object({
    cidr_block = string
    az = string
    public = optional(bool, false)
  }))

  validation {
    # sub1={cidr=}, sub2={cidr2} ..[true, true, false]
    condition = alltrue([for config in var.subnet_config: can(cidrnetmask(config.cidr_block))])
    error_message = "This is not correct CIDR for subenet."
  }
}