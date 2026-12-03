resource "podman_container" "qdrant" {
  container_host = local.container_host
  name           = "qdrant"
  image          = "qdrant:latest"

  port_mappings = [
    for key, value in var.qdrant_ports:
    {
      host_port = tonumber(key),
      container_port = tonumber(value)
    }
  ]

  env = {
    QDRANT__TELEMETRY_DISABLED = true
  }

  mounts = [
    for mount in var.qdrant_mounts:
    {
      target      = mount.target,
      source      = "${var.volume_base_path}/${mount.volume}/_data",
      options     = mount.options,
      type        = "bind"
    }
  ]
}
