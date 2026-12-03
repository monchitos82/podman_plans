variable "volume_base_path" {
  description = "Base path for container volumes"
  type        = string
  default     = "/home/mon/.local/share/containers/storage/volumes"
}

variable "jenkins_master_host" {
  description = "Jenkins master host"
  type        = string
  default     = "host.containers.internal"
}

variable "jenkins_master_port" {
  description = "Jenkins master listening port"
  type        = number
  default     = 10887
}

variable "jenkins_master_secret" {
  description = "API Key exposed by the master"
  type        = string
  default     = ""
  nullable    = false
  sensitive   = true
}

variable "jenkins_mounts" {
  description = "Volumes to mount (target, source, options"
  type = list(object({
    target  = string
    volume  = string
    options = list(string)
  }))
  default = [
    { target = "/home/jenkins/", volume = "jenkins-agent-data", options = ["z", "U"] },
    { target = "/home/jenkins/agent", volume = "jenkins-agent-agent", options = ["z", "U"] },
    { target = "/home/jenkins/.jenkins", volume = "jenkins-agent-jenkins", options = ["z", "U"] },
    { target = "/opt/deploy/", volume = "blog-data", options = ["z", "rw"] }
  ]
}
