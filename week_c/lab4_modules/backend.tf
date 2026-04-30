terraform {
  backend "gcs" {
    bucket  = "taaopsfirstterraformbucket"
    prefix  = "terraform/gke-state-0418"
  }

  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "~> 6.36.0"
    }
  }
}