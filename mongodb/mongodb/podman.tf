resource "podman_container" "mongodb" {
  container_host = local.container_host
  name           = "mongodb"
  image          = "mongo:latest"

  port_mappings = [
    for key, value in var.mongodb_ports:
    {
      host_port = tonumber(key),
      container_port = tonumber(value)
    }
  ]

  mounts = [
    for mount in var.mongodb_mounts:
    {
      target      = mount.target,
      source      = "${var.volume_base_path}/${mount.volume}/_data",
      options     = mount.options,
      type        = "bind"
    }
  ]
}
