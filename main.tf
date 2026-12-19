resource "aws_vpc" "main" {
  cidr_block       = var.cidr_block
  instance_tenancy = "default"
  enable_dns_hostnames = true

  tags = local.vpc_final_tags
}

resource "aws_internet_gateway" "main" {
  vpc_id = aws_vpc.main.id  #vpc assosiation

  tags = local.igw_final_tags
}

# resource "aws_subnet" "main" {
#   count = length(var.public_subnet_cidr)
#   vpc_id     = aws_vpc.main.id
#   cidr_block = var.public_subnet_cidr[count.index]

#   tags = {
#     Name = "Main"
#   }
# }


