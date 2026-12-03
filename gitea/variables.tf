variable "volume_base_path" {
  description = "Base path for container volumes"
  type        = string
  default     = "/home/mon/.local/share/containers/storage/volumes"
}

variable "gitea_ports" {
  description = "Ports to expose (host:container)"
  type        = map
  default     = {
    "3011" = "3000",
    "2222" = "22"
  }
}

variable "gitea_mounts" {
  description = "Volumes to mount (target, source, options"
  type = list(object({
    target  = string
    volume  = string
    options = list(string)
  }))
  default = [
    { target = "/data", volume = "gitea-data", options = ["z", "U"] }
  ]
}
