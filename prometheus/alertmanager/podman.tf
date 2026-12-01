resource "podman_container" "alertmanager" {
  container_host = local.container_host
  name           = "alertmanager"
  image          = "prom/alertmanager:latest"
  
  port_mappings = [
    for key, value in var.alertmanager_ports:
    { container_port = key,  host_port = value }
  ]

  env = {
    ALERTMANAGER_LOG_LEVEL = "warn"
  }

  mounts = [
    {
      target      = "/alertmanager"
      source      = "${var.volume_base_path}/alertmanager-data/_data"
      options     = ["z", "U"]
      type        = "bind"
    },
    {
      target      = "/etc/alertmanager"
      source      = "${var.volume_base_path}/alertmanager-config/_data"
      options     = ["z", "U"]
      type        = "bind"
    }
  ]
}
