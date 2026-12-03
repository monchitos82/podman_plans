variable "mongoexpress_ports" {
  description = "Ports to expose for mongoexpress"
  type        = map
  default     = {
    "8081" = "38081"
  }
}


variable "volume_base_path" {
  description = "Base path for container volumes"
  type        = string
  default     = "/home/mon/.local/share/containers/storage/volumes"
}
