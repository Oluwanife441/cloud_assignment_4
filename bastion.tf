# Creating instance to be attached to public subnet(Bastion Host)
resource "aws_instance" "bastion-ec2" {
  ami                         = "ami-0532be01f26a3de55"
  instance_type               = "t3.micro"
  key_name                    = aws_key_pair.ssh_key.key_name
  subnet_id                   = aws_subnet.my_public_subnet.id
  associate_public_ip_address = true

  vpc_security_group_ids = [
    aws_security_group.bastion_ec2_sg.id
  ]


  tags = {
    Name = "bastion-ec2"
  }
}

# SG for Bastion Host
resource "aws_security_group" "bastion_ec2_sg" {
  name        = "bastion_ec2_sg"
  description = "Allow SSH inbound traffic"
  vpc_id      = aws_vpc.my_vpc.id


  tags = {
    Name = "allow_ssh"
  }
}

# Inbound and Outband Access
resource "aws_security_group_rule" "allow_tls_ipv4" {
  type              = "ingress"
  security_group_id = aws_security_group.bastion_ec2_sg.id
  cidr_blocks       = ["197.211.59.112/32"]

  from_port = 22
  protocol  = "tcp"
  to_port   = 22
}

resource "aws_vpc_security_group_egress_rule" "allow_all_traffic_ipv4" {
  security_group_id = aws_security_group.bastion_ec2_sg.id
  cidr_ipv4         = "0.0.0.0/0"
  ip_protocol       = "-1" # semantically equivalent to all ports
}

# Deploying Key
resource "aws_key_pair" "ssh_key" {
  key_name   = "aws_new_key"
  public_key = file("C:/Users/DELL E7470/.ssh/aws_new_key.pub")
}
