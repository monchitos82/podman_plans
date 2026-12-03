variable "volume_base_path" {
  description = "Base path for container volumes"
  type        = string
  default     = "/home/mon/.local/share/containers/storage/volumes"
}

variable "nginx_ports" {
  description = "Ports to expose (host:container)"
  type        = map
  default     = {
    "2080" = "80",
    "2043" = "443"
  }
}

variable "nginx_mounts" {
  description = "Volumes to mount (target, source, options"
  type = list(object({
    target  = string
    volume  = string
    options = list(string)
  }))
  default = [
    { target = "/usr/share/nginx/html/", volume = "blog-data", options = ["z", "ro"] }
  ]
}
