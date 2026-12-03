resource "podman_container" "redis-insight" {
  container_host = local.container_host
  name           = "redis-insight"
  image          = "docker.io/redis/redisinsight:latest"

  port_mappings = [
    {
      container_port = var.redis-insight_port
      host_port      = var.redis-insight_port
    }
  ]
  mounts = [
    {
      target  = "/data"
      source  = "${var.volume_base_path}/redis-insight-data/_data"
      options = ["z", "U"]
      type    = "bind"
    }
  ]
}
