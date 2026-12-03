variable "volume_base_path" {
  description = "Base path for container volumes"
  type        = string
  default     = "/home/mon/.local/share/containers/storage/volumes"
}

variable "valkey_ports" {
  description = "Ports to expose (host:container)"
  type        = map
  default     = {
    "6379" = "6379"
  }
}

variable "valkey_mounts" {
  description = "Volumes to mount (target, source, options"
  type = list(object({
    target  = string
    volume  = string
    options = list(string)
  }))
  default = [
    { target = "/data", volume = "valkey-data", options = ["z", "U"] }
  ]
}
