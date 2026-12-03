variable "redis-insight_port" {
  description = "Port to expose Redis Insight"
  type        = number
  default     = 5540
}

variable "volume_base_path" {
  description = "Base path for container volumes"
  type        = string
  default     = "/home/mon/.local/share/containers/storage/volumes"
}
