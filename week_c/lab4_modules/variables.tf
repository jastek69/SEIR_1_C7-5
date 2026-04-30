variable "project_id" {
  description = "taaops"
  type        = string
}

variable "region" {
  description = "GCP Region"
  type        = string
  default     = "us-central1"
}

variable "zone" {
  description = "GCP Zone"
  type        = string
  default     = "us-central1-a"
}

variable "cluster_name" {
  description = "galactus-gke"
  type        = string
  default     = "primary"
}

variable "network_name" {
  description = "taaops-vpc"
  type        = string
  default     = "main"
}

variable "subnetwork_name" {
  description = "taaops-subnetwork"
  type        = string
  default     = "private"
}

variable "environment" {
  description = "Environment name (dev, stage, prod)"
  type        = string
}

variable "node_machine_type" {
  type    = string
  default = "e2-standard-2"
}

variable "general_node_count" {
  type    = number
  default = 1
}