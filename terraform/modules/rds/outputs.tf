output "endpoint" {
  value = aws_db_instance.this.address
}

output "port" {
  value = aws_db_instance.this.port
}

output "password_ssm_parameter" {
  value = aws_ssm_parameter.db_password.name
}
