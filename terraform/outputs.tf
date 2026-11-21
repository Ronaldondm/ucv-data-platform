output "data_lake_bucket" {
  value = aws_s3_bucket.data_lake.bucket
}

output "domain_catalogs" {
  value = { for k, v in aws_glue_catalog_database.domains : k => v.name }
}

output "floci_endpoint" {
  value = "http://localhost:4566"
}
