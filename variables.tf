variable "vpc_config" {
    description = "to get the cidr block and name of vpc"
    type = object({
        cidr_block           = string
        name                 = string
    })

    validation {
        condition     = can(cidrnetmask(var.vpc_config.cidr_block))
        error_message = "The provided CIDR block is not valid. -${var.vpc_config.cidr_block}"
    }
}

variable "subnet_config" {
    description = "to get the cidr block and az of subnets"
    type = map (object({
        cidr_block           = string
        availability_zone    = string
        public = optional(bool, false)
    }))

    validation {
        condition     = alltrue([for subnet in values(var.subnet_config) : can(cidrnetmask(subnet.cidr_block))])
        error_message = "One or more provided CIDR blocks for subnets are not valid."
    }
}