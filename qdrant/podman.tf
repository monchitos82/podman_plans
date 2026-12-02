resource "podman_container" "qdrant" {
  container_host = local.container_host
  name           = "qdrant"
  image          = "qdrant:latest"

  port_mappings = [
    {
      container_port = var.qdrant_port
      host_port      = var.qdrant_port
    }
  ]

  env = {
    QDRANT__TELEMETRY_DISABLED = true
  }

  mounts = [
    {
      target      = "/qdrant/storage"
      source      = "${var.volume_base_path}/qdrant-data/_data"
      options     = ["z", "U"]
      type        = "bind"
    }
  ]
}
