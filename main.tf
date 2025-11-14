terraform {
  required_version = ">= 1.6.0"

  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "~> 6.0"
    }
  }

  backend "gcs" {
    bucket = "firefly-tfstate-backend/"
    prefix = "terraform/state"
  }
}

provider "google" {
  project = var.project_id
  region  = var.region
  zone    = var.zone
}

# GCS Bucket for Logs
resource "google_storage_bucket" "sql_logs_bucket" {
  name          = "platform-dev-sql-logs"
  location      = var.region
  force_destroy = true

  versioning {
    enabled = true
  }

  labels = {
    environment = "dev"
    purpose     = "sql-logs"
  }
}

# Compute Instance for SQL Development
resource "google_compute_instance" "sql_dev_vm" {
  name         = "sql-dev-01"
  machine_type = "e2-micro"
  zone         = var.zone

  boot_disk {
    initialize_params {
      image = "debian-cloud/debian-12"
      size  = 10
    }
  }

  network_interface {
    network       = "default"
    access_config {} # Enables external IP
  }

  metadata = {
    startup-script = <<-EOT
      #!/bin/bash
      echo "SQL Dev Instance initialized via Terraform" > /var/tmp/terraform.txt
    EOT
  }

  labels = {
    environment = "dev"
    purpose     = "sql"
  }
}
