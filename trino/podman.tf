resource "podman_container" "trino" {
  container_host = local.container_host
  name           = "trino"
  image          = "trinodb/trino:latest"

  port_mappings = [
    for key, value in var.trino_ports:
    {
      host_port = tonumber(key),
      container_port = tonumber(value)
    }
  ]

  env = {
    CATALOG_MANAGEMENT = "dynamic"
  }

  mounts = [
    for mount in var.trino_mounts:
    {
      target      = mount.target,
      source      = "${var.volume_base_path}/${mount.volume}/_data",
      options     = mount.options,
      type        = "bind"
    }
  ]
}
