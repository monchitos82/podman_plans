variable "volume_base_path" {
  description = "Base path for container volumes"
  type        = string
  default     = "/home/mon/.local/share/containers/storage/volumes"
}

variable "prometheus_ports" {
  description = "Ports to expose (host:container)"
  type        = map
  default     = {
    "9090" = "9090"
  }
}

variable "prometheus_mounts" {
  description = "Volumes to mount (target, source, options"
  type = list(object({
    target  = string
    volume  = string
    options = list(string)
  }))
  default = [
    { target = "/prometheus", volume = "prometheus-data", options = ["z", "U"] },
    { target = "/etc/prometheus", volume = "prometheus-config", options = ["z", "U"] }
  ]
}
