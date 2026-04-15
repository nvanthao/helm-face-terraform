output "cluster_id" {
  description = "Unique identifier for the cluster"
  value       = random_id.cluster.hex
}

output "cluster_name" {
  description = "Full name of the cluster"
  value       = local.cluster_name
}
