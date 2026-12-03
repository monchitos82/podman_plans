variable "volume_base_path" {
  description = "Base path for container volumes"
  type        = string
  default     = "/home/mon/.local/share/containers/storage/volumes"
}

variable "openwebui_ports" {
  description = "Ports to expose (host:container)"
  type        = map
  default     = {
    "10810" = "10810"
  }
}

variable "ollama_base_url" {
  description = "Ollama API base URL"
  type        = string
  default     = "http://host.containers.internal:11434"
}

variable "database_url" {
  description = "Default database URL"
  type        = string
  default     = "sqlite:///data/webui.db"
}
variable "vector_db" {
  description = "Default vector db"
  type        = string
  default     = "chroma"
}

variable "qdrant_uri" {
  description = "Default Qdrant URL"
  type        = string
  default     = ""
}

variable "redis_url" {
  description = "Default Redis URL"
  type        = string
  default     = ""
}

variable "rag_embedding_model" {
  description = "RAG embedding model name"
  type        = string
  default     = ""
}

variable "rag_embedding_engine" {
  description = "RAG embedding engine name"
  type        = string
  default     = "ollama"
}

variable "rag_embedding_model_auto_update" {
  description = "Auto update RAG embedding model"
  type        = bool
  default     = false
}

variable "enable_rag_web_search" {
  description = "RAG web search enabled"
  type        = bool
  default     = false
}

variable "rag_top_k" {
  description = "RAG top K results"
  type        = number
  default     = 3
}

variable "chunk_size" {
  description = "Document chunk size"
  type        = number
  default     = 1000
}

variable "chunk_overlap" {
  description = "Overlap between chunks"
  type        = number
  default     = 100
}

variable "openwebui_use_gpu" {
  description = "Use host GPUs"
  type        = bool
  default     = false
}

variable "enable_otel" {
  description = "Emit data to OTEL"
  type        = bool
  default     = false
}

variable "otel_traces" {
  description = "Emit traces to OTEL"
  type        = bool
  default     = false
}

variable "otel_logs" {
  description = "Emit logs to OTEL"
  type        = bool
  default     = false
}

variable "otel_insecure" {
  description = "Emit unencrypted data to OTEL"
  type        = bool
  default     = false
}

variable "otel_endpoint" {
  description = "OTEL default endpoint"
  type        = string
  default     = "http://host.containers.internal:4317"
}

variable "openwebui_mounts" {
  description = "Volumes to mount (target, source, options"
  type = list(object({
    target  = string
    volume  = string
    options = list(string)
  }))
  default = [
    { target = "/app/backend/data", volume = "openwebui-data", options = ["z", "U"] }
  ]
}
