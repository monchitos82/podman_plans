variable "volume_base_path" {
  description = "Base path for container volumes"
  type        = string
  default     = "/home/mon/.local/share/containers/storage/volumes"
}

variable "qdrant_ports" {
  description = "Ports to expose (host:container)"
  type        = map
  default     = {
    "6333" = "6333"
  }
}

variable "qdrant_mounts" {
  description = "Volumes to mount (target, source, options"
  type = list(object({
    target  = string
    volume  = string
    options = list(string)
  }))
  default = [
    { target = "/qdrant/storage", volume = "qdrant-data", options = ["z", "U"] }
  ]
}
