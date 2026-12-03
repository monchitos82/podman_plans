variable "volume_base_path" {
  description = "Base path for container volumes"
  type        = string
  default     = "/home/mon/.local/share/containers/storage/volumes"
}

variable "jaeger_ports" {
  description = "Ports to expose (host:container)"
  type        = map
  default     = {
    "16686" = "16686"
  }
}

variable "elasticsearch_host" {
  type    = string
  default = "host.containers.internal"
}

variable "elasticsearch_port" {
  type    = number
  default = 9200
}

variable "elasticsearch_index_prefix" {
  type    = string
  default = "jaeger"
}

variable "elasticsearch_tags_as_fields" {
  type    = bool
  default = true
}

variable "jaeger_mounts" {
  description = "Volumes to mount (target, source, options"
  type = list(object({
    target  = string
    volume  = string
    options = list(string)
  }))
  default = [
    { target = "/tmp", volume = "jaeger-tmp", options = ["z", "U"] }
  ]
}
