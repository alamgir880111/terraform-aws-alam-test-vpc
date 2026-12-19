# Output the ID of the VPC created by this module
output "vpc_id" {
  value = aws_vpc.main.id  
}

locals {
  public_subnets_output = {
    for key, config in var.subnet_config : key => {
    subnet_id = aws_subnet.main[key].id
    az = aws_subnet.main[key].availability_zone
    } if config.public
  }
  private_subnets_output = {
    for key, config in var.subnet_config : key => {
    subnet_id = aws_subnet.main[key].id
    az = aws_subnet.main[key].availability_zone
    } if !config.public
  }
}

# Subnet details output
output "public_subnets" {
    value = local.public_subnets_output
}

output "private_subnets" {
    value = local.private_subnets_output
}