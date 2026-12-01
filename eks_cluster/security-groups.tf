resource "aws_security_group" "all_worker_mgmt" {
  name_prefix = "all_worker_management-"
  description = "Extra security group attached to gowebapp EKS worker nodes"
  vpc_id      = module.vpc.vpc_id

  tags = {
    Name    = "all_worker_management"
    cluster = "demo"
  }

  # name_prefix + create_before_destroy avoids name collisions on replacement
  lifecycle {
    create_before_destroy = true
  }
}

# Only allow traffic that originates inside this VPC (not all private ranges)
resource "aws_vpc_security_group_ingress_rule" "all_worker_mgmt_ingress" {
  description       = "Allow all inbound traffic from within the VPC"
  security_group_id = aws_security_group.all_worker_mgmt.id
  cidr_ipv4         = module.vpc.vpc_cidr_block
  ip_protocol       = "-1"
}

resource "aws_vpc_security_group_egress_rule" "all_worker_mgmt_egress" {
  description       = "Allow all outbound traffic (reaches the internet through the NAT gateway)"
  security_group_id = aws_security_group.all_worker_mgmt.id
  cidr_ipv4         = "0.0.0.0/0"
  ip_protocol       = "-1"
}