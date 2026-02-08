# Creating EIP for NAT Gateway
resource "aws_eip" "my_natgtw_eip" {
  domain = "vpc"
}

# Creating NAT Gateway - only attach eip to one resource - NAT Gateway 
resource "aws_nat_gateway" "my_nat_gateway" {
  allocation_id = aws_eip.my_natgtw_eip.id
  subnet_id     = aws_subnet.my_public_subnet.id
  depends_on    = [aws_internet_gateway.my_internet_gateway]
}
