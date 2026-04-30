# https://registry.terraform.io/providers/hashicorp/google/latest/docs/resources/container_cluster#nested_node_config

resource "google_container_node_pool" "primary_nodes" {
  name       = "${var.cluster_name}-node-pool"
  cluster    = google_container_cluster.primary.name
  location   = var.zone
  node_count = local.selected_node_config.node_count

  node_config {
    machine_type = local.selected_node_config.machine_type
  }
}