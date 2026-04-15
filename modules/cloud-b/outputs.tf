output "bucket_name" {
  description = "Generated name of the storage bucket"
  value       = "${local.bucket_name}-${random_string.suffix.result}"
}

output "storage_id" {
  description = "Unique identifier for the storage resource"
  value       = random_string.suffix.result
}
