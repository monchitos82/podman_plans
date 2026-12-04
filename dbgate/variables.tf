variable "volume_base_path" {
  description = "Base path for container volumes"
  type        = string
  default     = "/home/mon/.local/share/containers/storage/volumes"
}

variable "dbgate_ports" {
  description = "Ports to expose (host:container)"
  type        = map
  default     = {
    "33001" = "3000"
  }
}

variable "dbgate_log_level" {
  description = "Logging level"
  type        = string
  default     = "warn"
}

variable "dbgate_mounts" {
  description = "Volumes to mount (target, source, options"
  type = list(object({
    target  = string
    volume  = string
    options = list(string)
  }))
  default = [
    { target = "/root/.dbgate", volume = "dbgate-data", options = ["z", "U"] }
  ]
}
