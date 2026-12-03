resource "podman_container" "alertmanager" {
  container_host = local.container_host
  name           = "alertmanager"
  image          = "prom/alertmanager:latest"

  port_mappings = [
    for key, value in var.alertmanager_ports:
    {
      host_port = tonumber(key),
      container_port = tonumber(value)
    }
  ]

  env = {
    ALERTMANAGER_LOG_LEVEL = "warn"
  }

  mounts = [
    for mount in var.alertmanager_mounts:
    {
      target      = mount.target,
      source      = "${var.volume_base_path}/${mount.volume}/_data",
      options     = mount.options,
      type        = "bind"
    }
  ]
}
