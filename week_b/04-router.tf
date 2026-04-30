resource "google_compute_router" "taaops-router" {
  name    = "router"
  region  = "us-central1"
  network = google_compute_network.taaops.id

  bgp {
    asn = 64514
  }

  depends_on = [
    google_compute_network.taaops
  ]
}