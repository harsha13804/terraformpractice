output "primary_db_endpoint" {
  value = aws_db_instance.hvr_db_instance.address
}

output "read_replica_endpoint" {
  value = aws_db_instance.hvr_db_read_replica.address
}
