variable "mongodb_container_port" {
  description = "Port to expose MongoDB"
  type        = number
  default     = 27017
}

variable "mongodb_host_port" {
  description = "Port to forward into MongoDB"
  type        = number
  default     = 27017
}

variable "volume_base_path" {
  description = "Base path for container volumes"
  type        = string
  default     = "/home/mon/.local/share/containers/storage/volumes"
}
