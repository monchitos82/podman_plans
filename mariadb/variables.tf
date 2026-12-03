variable "volume_base_path" {
  description = "Base path for container volumes"
  type        = string
  default     = "/home/mon/.local/share/containers/storage/volumes"
}

variable "mariadb_ports" {
  description = "Ports to expose (host:container)"
  type        = map
  default     = {
    "3306" = "3306",
  }
}

variable "mariadb_db" {
  description = "Default db name"
  type        = string
  default     = "mariadb"
}

variable "mariadb_user" {
  description = "Default db user"
  type        = string
  default     = "mariadb"
}

variable "mariadb_mounts" {
  description = "Volumes to mount (target, source, options"
  type = list(object({
    target  = string
    volume  = string
    options = list(string)
  }))
  default = [
    { target = "/var/lib/mysql", volume = "mariadb-data", options = ["z", "U"] }
  ]
}
