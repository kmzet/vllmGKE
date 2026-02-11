
provider "google" {

  project = "YOUR_PROJECT_ID_HERE"

  region  = "us-central1"

  zone    = "us-central1-a"

}



# 1. Network (VPC)

resource "google_compute_network" "vpc" {

  name                    = "ai-inference-vpc"

  auto_create_subnetworks = false

}



resource "google_compute_subnetwork" "subnet" {

  name          = "ai-inference-subnet"

  region        = "us-central1"

  network       = google_compute_network.vpc.name

  ip_cidr_range = "10.10.0.0/24"

}



# 2. GKE Control Plane

resource "google_container_cluster" "primary" {

  name     = "ai-inference-cluster"

  location = "us-central1-a"

  

  remove_default_node_pool = true

  initial_node_count       = 1



  network    = google_compute_network.vpc.name

  subnetwork = google_compute_subnetwork.subnet.name

  

  deletion_protection = false

}



# 3. GPU Node Pool

resource "google_container_node_pool" "gpu_pool" {

  name       = "l4-gpu-pool"

  location   = "us-central1-a"

  cluster    = google_container_cluster.primary.name

  node_count = 1



  node_config {

    machine_type = "g2-standard-4"

    

    guest_accelerator {

      type  = "nvidia-l4"

      count = 1

      gpu_driver_installation_config {

        gpu_driver_version = "LATEST"

      }

    }



    labels = {

      "accelerator" = "nvidia-l4"

    }



    oauth_scopes = [

      "https://www.googleapis.com/auth/cloud-platform"

    ]

  }

}

