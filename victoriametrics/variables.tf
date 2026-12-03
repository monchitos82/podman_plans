variable "volume_base_path" {
  description = "Base path for container volumes"
  type        = string
  default     = "/home/mon/.local/share/containers/storage/volumes"
}

variable "victoriametrics_ports" {
  description = "Ports to expose (host:container)"
  type        = map
  default     = {
    "8429" = "8429",
    "8428" = "8428"
  }
}

variable "victoriametrics_retention_period" {
  description = "Default retention period"
  type        = string
  default     = "1y"
}

variable "victoriametrics_mounts" {
  description = "Volumes to mount (target, source, options"
  type = list(object({
    target  = string
    volume  = string
    options = list(string)
  }))
  default = [
    { target = "/storage", volume = "victoriametrics", options = ["z", "U"] }
  ]
}
