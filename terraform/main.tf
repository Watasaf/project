provider "google" {
  project = var.project_id
  region  = var.region
  zone    = var.zone
}

resource "google_compute_firewall" "allow_ssh_and_3000" {
  name    = "tf-allow-ssh-3000"
  network = "default"

  allow {
    protocol = "tcp"
    ports    = ["22", "3000"]
  }

  source_ranges = ["0.0.0.0/0"]
  target_tags   = ["tf-nodeapp-vm"]
}

resource "google_compute_instance" "nodeapp_vm" {
  name         = "tf-nodeapp-vm"
  machine_type = var.machine_type
  zone         = var.zone
  tags         = ["tf-nodeapp-vm"]

  boot_disk {
    initialize_params {
      image = var.os_image
    }
  }

  network_interface {
    network = "default"
    access_config {}
  }

  metadata = {
    ssh-keys = "${var.ssh_user}:${var.ssh_pub_key}"
  }
}
