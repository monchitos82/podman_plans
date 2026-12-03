variable "volume_base_path" {
  description = "Base path for container volumes"
  type        = string
  default     = "/home/mon/.local/share/containers/storage/volumes"
}

variable "ollama_ports" {
  description = "Ports to expose (host:container)"
  type        = map
  default     = {
    "11434" = "11434"
  }
}

variable "ollama_no_cloud" {
  description = "Do not use ollama cloud"
  type        = string
  default     = "1"
}

variable "ollama_host" {
  description = "Ollama default host"
  type        = string
  default     = "0.0.0.0"
}

variable "ollama_flash_attention" {
  description = "Use flash attention"
  type        = string
  default     = "1"
}

variable "ollama_vulkan" {
  description = "Use vulkan controllers"
  type        = string
  default     = "1"
}

variable "ollama_num_parallel" {
  description = "Number of parallel prompts"
  type        = string
  default     = "1"
}

variable "ollama_context_length" {
  description = "Context window length"
  type        = string
  default     = "4096"
}

variable "ollama_igpu_enable" {
  description = "Use internal GPU"
  type        = string
  default     = "1"
}

variable "ollama_use_gpu" {
  description = "Use host GPUs"
  type        = bool
  default     = false
}

variable "ollama_mounts" {
  description = "Volumes to mount (target, source, options"
  type = list(object({
    target  = string
    volume  = string
    options = list(string)
  }))
  default = [
    { target = "/root/.ollama", volume = "ollama-data", options = ["z", "U"] }
  ]
}
