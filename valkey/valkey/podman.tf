resource "podman_container" "valkey" {
  container_host = local.container_host
  name           = "valkey"
  image          = "valkey/valkey:latest"
  command        = ["valkey-server"]

  port_mappings = [
    for key, value in var.valkey_ports:
    {
      host_port = tonumber(key),
      container_port = tonumber(value)
    }
  ]

  mounts = [
    for mount in var.valkey_mounts:
    {
      target      = mount.target,
      source      = "${var.volume_base_path}/${mount.volume}/_data",
      options     = mount.options,
      type        = "bind"
    }
  ]
}
