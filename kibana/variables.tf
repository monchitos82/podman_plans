variable "volume_base_path" {
  description = "Base path for container volumes"
  type        = string
  default     = "/home/mon/.local/share/containers/storage/volumes"
}

variable "kibana_ports" {
  description = "Ports to expose (host:container)"
  type        = map
  default     = {
    "5601" = "5601",
  }
}

variable "elasticsearch_hosts" {
  description = "Elasticsearch host URLs"
  type        = list
  default     = ["http://host.containers.internal/9200"]
}

variable "kibana_mounts" {
  description = "Volumes to mount (target, source, options"
  type = list(object({
    target  = string
    volume  = string
    options = list(string)
  }))
  default = [
    { target = "/usr/share/kibana/data", volume = "kibana-data", options = ["z", "U"] }
  ]
}
