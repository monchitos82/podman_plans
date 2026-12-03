variable "volume_base_path" {
  description = "Base path for container volumes"
  type        = string
  default     = "/home/mon/.local/share/containers/storage/volumes"
}

variable "redis-insight_ports" {
  description = "Ports to expose (host:container)"
  type        = map
  default     = {
    "5540" = "5540"
  }
}

variable "redis-insight_mounts" {
  description = "Volumes to mount (target, source, options"
  type = list(object({
    target  = string
    volume  = string
    options = list(string)
  }))
  default = [
    { target = "/data", volume = "redis-insight-data", options = ["z", "U"] }
  ]
}
