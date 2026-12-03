variable "volume_base_path" {
  description = "Base path for container volumes"
  type        = string
  default     = "/home/mon/.local/share/containers/storage/volumes"
}

variable "rabbitmq_ports" {
  description = "Ports to expose (host:container)"
  type        = map
  default     = {
    "5672" = "5672",
    "15672" = "15672"
  }
}

variable "rabbitmq_mounts" {
  description = "Volumes to mount (target, source, options"
  type = list(object({
    target  = string
    volume  = string
    options = list(string)
  }))
  default = [
    { target = "/var/lib/rabbitmq", volume = "rabbitmq-data", options = ["z", "U"] }
  ]
}
