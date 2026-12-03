resource "podman_container" "gitea" {
  container_host = local.container_host
  name           = "gitea"
  image          = "docker.io/gitea/gitea:latest"

  port_mappings = [
    for key, value in var.gitea_ports:
    {
      host_port = tonumber(key),
      container_port = tonumber(value)
    }
  ]

  mounts = [
    for mount in var.gitea_mounts:
    {
      target      = mount.target,
      source      = "${var.volume_base_path}/${mount.volume}/_data",
      options     = mount.options,
      type        = "bind"
    }
  ]
}
