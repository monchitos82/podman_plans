resource "podman_container" "redis-insight" {
  container_host = local.container_host
  name           = "redis-insight"
  image          = "docker.io/redis/redisinsight:latest"

  port_mappings = [
    for key, value in var.redis-insight_ports:
    {
      host_port = tonumber(key),
      container_port = tonumber(value)
    }
  ]

  mounts = [
    for mount in var.redis-insight_mounts:
    {
      target      = mount.target,
      source      = "${var.volume_base_path}/${mount.volume}/_data",
      options     = mount.options,
      type        = "bind"
    }
  ]
}
