resource "podman_container" "mongoexpress" {
  container_host = local.container_host
  name           = "mongoexpress"
  image          = "mongo-express"

  port_mappings = [
    for key, value in var.mongoexpress_ports:
    {
      host_port = tonumber(key),
      container_port = tonumber(value)
    }
  ]

  env = {
    ME_CONFIG_MONGODB_URL = "mongodb://host.containers.internal:27017"
  }

  mounts = [
    for mount in var.mongoexpress_mounts:
    {
      target      = mount.target,
      source      = "${var.volume_base_path}/${mount.volume}/_data",
      options     = mount.options,
      type        = "bind"
    }
  ]
}
