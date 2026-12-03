variable "volume_base_path" {
  description = "Base path for container volumes"
  type        = string
  default     = "/home/mon/.local/share/containers/storage/volumes"
}

variable "mongoexpress_ports" {
  description = "Ports to expose (host:container)"
  type        = map
  default     = {
    "38081" = "8081",
  }
}

variable "mongoexpress_mounts" {
  description = "Volumes to mount (target, source, options"
  type = list(object({
    target  = string
    volume  = string
    options = list(string)
  }))
  default = [
    { target = "/var/lib/mongoexpress", volume = "mongoexpress-data", options = ["z", "U"] }
  ]
}
