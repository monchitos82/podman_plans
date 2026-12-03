resource "podman_container" "otel_collector" {
  container_host = local.container_host
  name           = "otel-collector"
  image          = var.otel_image

  port_mappings = [
    for key, value in var.otel_ports:
    {
      host_port = tonumber(key),
      container_port = tonumber(value)
    }
  ]

  mounts = [
    {
      target  = "/etc"
      source  = "${var.volume_base_path}/otel-config/_data"
      options = ["z", "U"]
      type    = "bind"
    }
  ]
}
