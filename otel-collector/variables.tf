variable "volume_base_path" {
  description = "Base path for container volumes"
  type        = string
  default     = "/home/mon/.local/share/containers/storage/volumes"
}

variable "otel_image" {
  description = "The local image name for the OTEL collector"
  type        = string
  default     = "localhost/otel-collector:latest"
}

variable "otel_ports" {
  description = "Ports to expose (host:container)"
  type        = map
  default     = {
    "4317" = "4317",
    "4318" = "4318"
  }
}

variable "otel_mounts" {
  description = "Volumes to mount (target, source, options"
  type = list(object({
    target  = string
    volume  = string
    options = list(string)
  }))
  default = [
    { target = "/etc", volume = "otel-config", options = ["z", "U"] }
  ]
}
