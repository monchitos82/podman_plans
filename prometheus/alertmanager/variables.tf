variable "volume_base_path" {
  description = "Base path for container volumes"
  type        = string
  default     = "/home/mon/.local/share/containers/storage/volumes"
}

variable "alertmanager_ports" {
  description = "Ports to expose for alertmanager"
  type        = map
  default     = {
    "9093" = "9093"
  }
}

