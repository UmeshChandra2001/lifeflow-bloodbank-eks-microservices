output "vpc_id" {
  value = aws_vpc.BB_VPC.id
}

output "public_subnet_ids" {
  value = [
    aws_subnet.BB_PUB_SUBNET_1.id,
    aws_subnet.BB_PUB_SUBNET_2.id
  ]
}

output "private_subnet_ids" {
  value = [
    aws_subnet.BB_PRIV_SUBNET_1.id,
    aws_subnet.BB_PRIV_SUBNET_2.id
  ]
}

output "security_group_id" {
  value = aws_security_group.BB_SG.id
}
