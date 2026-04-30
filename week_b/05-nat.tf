resource "google_compute_router_nat" "taaops-nat" {
  name   = "nat"
  router = google_compute_router.taaops-router.name
  region = "us-central1"

  source_subnetwork_ip_ranges_to_nat = "LIST_OF_SUBNETWORKS"
  nat_ip_allocate_option             = "MANUAL_ONLY"

  subnetwork {
    name                    = google_compute_subnetwork.taaops-private.id
    source_ip_ranges_to_nat = ["ALL_IP_RANGES"]
  }

  nat_ips = [google_compute_address.taaops-nat.self_link]

  depends_on = [
    google_compute_router.taaops-router
  ]
}

resource "google_compute_address" "taaops-nat" {
  name         = "taaops-nat"
  region       = "us-central1"
  address_type = "EXTERNAL"
  network_tier = "PREMIUM"

  depends_on = [google_project_service.compute]
}