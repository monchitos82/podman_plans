variable "volume_base_path" {
  description = "Base path for container volumes"
  type        = string
  default     = "/home/mon/.local/share/containers/storage/volumes"
}

variable "mongodb_ports" {
  description = "Ports to expose (host:container)"
  type        = map
  default     = {
    "27017" = "27017",
  }
}

variable "mongodb_mute_logging" {
  description = "Mute logging to syslog"
  type        = bool
  default     = true
}

variable "mongodb_mounts" {
  description = "Volumes to mount (target, source, options"
  type = list(object({
    target  = string
    volume  = string
    options = list(string)
  }))
  default = [
    { target = "/data/db", volume = "mongodb-data", options = ["z", "U"] },
    { target = "/data/configdb", volume = "mongodb-config", options = ["z", "U"] }
  ]
}
