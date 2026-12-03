variable "volume_base_path" {
  description = "Base path for container volumes"
  type        = string
  default     = "/home/mon/.local/share/containers/storage/volumes"
}

variable "trino_ports" {
  description = "Ports to expose (host:container)"
  type        = map
  default     = {
    "10886" = "8080"
  }
}

variable "trino_mounts" {
  description = "Volumes to mount (target, source, options"
  type = list(object({
    target  = string
    volume  = string
    options = list(string)
  }))
  default = [
    { target = "/etc/trino", volume = "trino-config", options = ["z", "U"] },
    { target = "/etc/trino/catalog", volume = "trino-catalog", options = ["z", "U"] }
  ]
}
