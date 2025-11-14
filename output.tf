# Outputs
output "bucket_name" {
  value = google_storage_bucket.sql_logs_bucket.name
}
output "bucket_url" {
  value = "gs://${google_storage_bucket.sql_logs_bucket.name}"
}
output "vm_name" {
  value = google_compute_instance.sql_dev_vm.name
}
output "vm_external_ip" {
  value = google_compute_instance.sql_dev_vm.network_interface[0].access_config[0].nat_ip
}
output "vm_internal_ip" {
  value = google_compute_instance.sql_dev_vm.network_interface[0].network_ip
}