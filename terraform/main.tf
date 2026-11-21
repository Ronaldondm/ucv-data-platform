resource "aws_s3_bucket" "data_lake" {
  bucket        = "ucv-data-platform"
  force_destroy = true
}

resource "aws_glue_catalog_database" "domains" {
  for_each   = toset(["customers", "products", "sales"])
  name       = "${each.key}_domain"
  catalog_id = "000000000000"
}
