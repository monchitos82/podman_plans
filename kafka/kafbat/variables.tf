variable "volume_base_path" {
  description = "Base path for container volumes"
  type        = string
  default     = "/home/mon/.local/share/containers/storage/volumes"
}

variable "kafbat_ports" {
  description = "Ports to expose (host:container)"
  type        = map
  default     = {
    "28088" = "8080"
  }
}

variable "kafbat_log_level" {
  description = "Logging level"
  type        = string
  default     = "warn"
}

variable "kafbat_dynamic_config" {
  description = "Dynamic config enabled"
  type        = string
  default     = true
}

variable "kafka_cluster" {
  description = "Kafka cluster to monitor"
  type        = string
  default     = "kafka_cluster"
}

variable "kafka_listener_url" {
  description = "Kafka cluster listener URL"
  type        = string
  default     = "host.containers.internal:29092"
}

variable "prometheus_url" {
  description = "Prometheus scraper URL"
  type        = string
  default     = "http://host.containers.internal:9090"
}

variable "emit_metrics" {
  description = "Emit metrics to prometheus"
  type        = bool
  default     = true
}
