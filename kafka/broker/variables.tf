variable "volume_base_path" {
  description = "Base path for container volumes"
  type        = string
  default     = "/home/mon/.local/share/containers/storage/volumes"
}

variable "kafka_host" {
  type    = string
  default = "host.containers.internal"
}

variable "kafka_ports" {
  description = "Ports to expose (host:container)"
  type        = map
  default     = {
    "9092" = "9092",
    "9093" = "9093",
    "29092" = "29092",
    "29093" = "29093"
  }
}

variable "kafka_plaintext_port" {
  type    = number
  default = 9092
}

variable "kafka_listener_port" {
  type    = number
  default = 29092
}

variable "kafka_controller_port" {
  type    = number
  default = 29093
}

variable "kafka_controller_security_map" {
  type    = string
  default = "CONTROLLER:PLAINTEXT,PLAINTEXT:PLAINTEXT,PLAINTEXT_HOST:PLAINTEXT"
}

variable kafka_cluster {
  type    = string
  default = "kafka_cluster"
}

variable "memory_config" {
  description = "Memory config for the container"
  type        = string
  default     = null
}

variable "kafka_mounts" {
  description = "Volumes to mount (target, source, options"
  type = list(object({
    target  = string
    volume  = string
    options = list(string)
  }))
  default = [
    { target = "/var/lib/kafka/data", volume = "kafka-data", options = ["z", "U"] },
    { target = "/etc/kafka/secrets", volume = "kafka-secrets", options = ["z", "U"] },
    { target = "/mnt/shared/config", volume = "kafka-shared", options = ["z", "U"] }
  ]
}
