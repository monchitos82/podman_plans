variable "volume_base_path" {
  description = "Base path for container volumes"
  type        = string
  default     = "/home/mon/.local/share/containers/storage/volumes"
}

variable "postgresql_user" {
  description = "Default postgres user"
  type        = string
  default     = "postgresql"
}

variable "postgresql_db" {
  description = "Default postgres database"
  type        = string
  default     = "postgresql"
}

variable "postgresql_ports" {
  description = "Ports to expose (host:container)"
  type        = map
  default     = {
    "15432" = "5432"
  }
}

variable "postgresql_mounts" {
  description = "Volumes to mount (target, source, options"
  type = list(object({
    target  = string
    volume  = string
    options = list(string)
  }))
  default = [
    { target = "/var/lib/postgresql", volume = "postgresql-replica-data", options = ["z", "U"] }
  ]
}
