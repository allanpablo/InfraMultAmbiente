output "vpc_id" {
  value       = aws_vpc.main.id
  description = "ID da VPC criada"
}

output "vpc_cidr_block" {
  value       = aws_vpc.main.cidr_block
  description = "Bloco CIDR da VPC"
}

output "public_subnet_ids" {
  value       = aws_subnet.public[*].id
  description = "Lista dos IDs das subnets publicas"
}

output "private_subnet_ids" {
  value       = aws_subnet.private[*].id
  description = "Lista dos IDs das subnets privadas"
}

output "internet_gateway_id" {
  value       = aws_internet_gateway.main.id
  description = "ID do Internet Gateway"
}

output "nat_gateway_id" {
  value       = aws_nat_gateway.main.id
  description = "ID do NAT Gateway"
}
