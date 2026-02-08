# Creating Instance that lives in a private subnet - with communication only via Bastion Host
resource "aws_instance" "private-ec2" {
  ami                    = "ami-0532be01f26a3de55"
  instance_type          = "t3.micro"
  subnet_id              = aws_subnet.my_private_subnet.id
key_name = aws_key_pair.ssh_key.key_name

  vpc_security_group_ids = [
    aws_security_group.private_ec2_sg.id
  ]

  tags = {
    Name = "private-ec2-instance"
  }
}

# SG for Private Instance
resource "aws_security_group" "private_ec2_sg" {
  name        = "private_ec2_sg"
  description = "Allow SSH from baston ssh"
  vpc_id      = aws_vpc.my_vpc.id


  tags = {
    Name = "allow_ssh"
  }
}

resource "aws_security_group_rule" "allow_private_ipv4" {
  type                     = "ingress"
  source_security_group_id = aws_security_group.bastion_ec2_sg.id
  security_group_id        = aws_security_group.private_ec2_sg.id
  from_port                = 22
  protocol                 = "tcp"
  to_port                  = 22
}