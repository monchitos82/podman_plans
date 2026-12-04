resource "podman_container" "dbgate" {
  container_host = local.container_host
  name           = "dbgate"
  image          = "dbgate/dbgate:latest"

  port_mappings = [
    for key, value in var.dbgate_ports:
    {
      host_port = tonumber(key),
      container_port = tonumber(value)
    }
  ]

  env = {
      LOG_LEVEL         = var.dbgate_log_level
      CONSOLE_LOG_LEVEL = var.dbgate_log_level
      FILE_LOG_LEVEL    = var.dbgate_log_level
  }

  mounts = [
    for mount in var.dbgate_mounts:
    {
      target      = mount.target,
      source      = "${var.volume_base_path}/${mount.volume}/_data",
      options     = mount.options,
      type        = "bind"
    }
  ]
}
