resource "podman_container" "rabbitmq" {
  container_host = local.container_host
  name           = "rabbitmq"
  image          = "rabbitmq:management"

  port_mappings = [
    for key, value in var.rabbitmq_ports:
    {
      host_port = tonumber(key),
      container_port = tonumber(value)
    }
  ]

  mounts = [
    for mount in var.rabbitmq_mounts:
    {
      target      = mount.target,
      source      = "${var.volume_base_path}/${mount.volume}/_data",
      options     = mount.options,
      type        = "bind"
    }
  ]
}
