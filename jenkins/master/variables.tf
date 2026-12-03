variable "volume_base_path" {
  description = "Base path for container volumes"
  type        = string
  default     = "/home/mon/.local/share/containers/storage/volumes"
}

variable "jenkins_ports" {
  description = "Ports to expose (host:container)"
  type        = map
  default     = {
    "10887" = "8080",
    "10888" = "8443"
  }
}

variable "jenkins_mounts" {
  description = "Volumes to mount (target, source, options"
  type = list(object({
    target  = string
    volume  = string
    options = list(string)
  }))
  default = [
    { target = "/var/jenkins_home", volume = "jenkins-data", options = ["z", "U"] }
  ]
}
