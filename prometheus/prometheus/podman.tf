resource "podman_container" "prometheus" {
  container_host = local.container_host
  name           = "prometheus"
  image          = "prom/prometheus:latest"

  port_mappings = [
    for key, value in var.prometheus_ports:
    {
      host_port = tonumber(key),
      container_port = tonumber(value)
    }
  ]

  mounts = [
    for mount in var.prometheus_mounts:
    {
      target      = mount.target,
      source      = "${var.volume_base_path}/${mount.volume}/_data",
      options     = mount.options,
      type        = "bind"
    }
  ]
}
