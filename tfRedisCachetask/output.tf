output "vpc_id" {
  value = aws_vpc.main.id
}

output "rds_master_endpoint" {
  value = aws_db_instance.master.endpoint
}

output "rds_reader_endpoint" {
  value = aws_db_instance.reader.endpoint
}

output "redis_endpoint" {
  value = aws_elasticache_replication_group.redis.primary_endpoint_address
}

output "redis_port" {
  value = aws_elasticache_replication_group.redis.port
}
