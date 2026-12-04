output "vpc_id" {
  value = aws_vpc.main.id
}

output "instance_public_ips" {
  value = aws_instance.web[*].public_ip
}

output "db_endpoint" {
  value = aws_db_instance.default.endpoint
}

output "dns_record" {
  value = aws_route53_record.app.fqdn
}