resource "podman_container" "nginx" {
  container_host = local.container_host
  name           = "nginx"
  image          = "nginx:latest"

  port_mappings = [
    for key, value in var.nginx_ports:
    {
      host_port = tonumber(key),
      container_port = tonumber(value)
    }
  ]

  mounts = [
    for mount in var.nginx_mounts:
    {
      target      = mount.target,
      source      = "${var.volume_base_path}/${mount.volume}/_data",
      options     = mount.options,
      type        = "bind"
    }
  ]
}
