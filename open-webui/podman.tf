resource "podman_container" "open-webui" {
  container_host = local.container_host
  name           = "open-webui"
  image          = "ghcr.io/open-webui/open-webui:main"
  devices        = var.openwebui_use_gpu ? [
    {
      path      = "nvidia.com/gpu=all"
      host_path = "nvidia.com/gpu=all"
    }
  ] : []

  port_mappings = [
    for key, value in var.openwebui_ports:
    {
      host_port = tonumber(key),
      container_port = tonumber(value)
    }
  ]

  env = {
    OLLAMA_BASE_URL                 = var.ollama_base_url
    DATABASE_URL                    = var.database_url
    VECTOR_DB                       = var.vector_db
    QDRANT_URI                      = var.qdrant_uri
    REDIS_URL                       = var.redis_url
    RAG_EMBEDDING_MODEL             = var.rag_embedding_model
    RAG_EMBEDDING_ENGINE            = var.rag_embedding_engine
    RAG_EMBEDDING_MODEL_AUTO_UPDATE = var.rag_embedding_model_auto_update
    ENABLE_RAG_WEB_SEARCH           = var.enable_rag_web_search
    RAG_TOP_K                       = var.rag_top_k
    CHUNK_SIZE                      = var.chunk_size
    CHUNK_OVERLAP                   = var.chunk_overlap
    ENABLE_OTEL                     = var.enable_otel
    ENABLE_OTEL_TRACES              = var.otel_traces
    ENABLE_OTEL_LOGS                = var.otel_logs
    OTEL_EXPORTER_OTLP_ENDPOINT     = var.otel_endpoint
    OTEL_EXPORTER_OTLP_INSECURE     = var.otel_insecure
  }

  mounts = [
    for mount in var.openwebui_mounts:
    {
      target      = mount.target,
      source      = "${var.volume_base_path}/${mount.volume}/_data",
      options     = mount.options,
      type        = "bind"
    }
  ]
}
