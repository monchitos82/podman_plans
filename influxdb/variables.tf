variable "volume_base_path" {
  description = "Base path for container volumes"
  type        = string
  default     = "/home/mon/.local/share/containers/storage/volumes"
}

variable "influx_ports" {
  description = "Ports to expose (host:container)"
  type        = map
  default     = {
    "8086" = "8086"
  }
}

variable "influx_user" {
  type        = string
  default     = "influxadmin"
}

variable "influx_org" {
  type        = string
  default     = "local"
}

variable "influx_bucket" {
  type        = string
  default     = "local"
}

variable "influx_mounts" {
  description = "Volumes to mount (target, source, options"
  type = list(object({
    target  = string
    volume  = string
    options = list(string)
  }))
  default = [
    { target = "/var/lib/influxdb2", volume = "influx-data", options = ["z", "U"] },
    { target = "/etc/influxdb2", volume = "influx-config", options = ["z", "U"] }
  ]
}
