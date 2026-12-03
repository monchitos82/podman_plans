variable "volume_base_path" {
  description = "Base path for container volumes"
  type        = string
  default     = "/home/mon/.local/share/containers/storage/volumes"
}

variable "alertmanager_ports" {
  description = "Ports to expose (host:container)"
  type        = map
  default     = {
    "9093" = "9093"
  }
}

variable "alertmanager_mounts" {
  description = "Volumes to mount (target, source, options"
  type = list(object({
    target  = string
    volume  = string
    options = list(string)
  }))
  default = [
    { target = "/alertmanager", volume = "alertmanager-data", options = ["z", "U"] },
    { target = "/etc/alertmanager", volume = "alertmanager-config", options = ["z", "U"] }
  ]
}
