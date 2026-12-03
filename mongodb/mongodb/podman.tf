resource "podman_container" "mongodb" {
  container_host = local.container_host
  name           = "mongodb"
  image          = "mongo:latest"
  command        = var.mongodb_mute_logging ? ["--quiet", "--logpath", "/dev/null"] : []


  port_mappings = [
    for key, value in var.mongodb_ports:
    {
      host_port = tonumber(key),
      container_port = tonumber(value)
    }
  ]

  env = {
    MONGO_INITDB_ROOT_USERNAME = "admin"
  }

  secret_env = {
    MONGO_INITDB_ROOT_PASSWORD = "mongodb_admin_password"
  }

  mounts = [
    for mount in var.mongodb_mounts:
    {
      target      = mount.target,
      source      = "${var.volume_base_path}/${mount.volume}/_data",
      options     = mount.options,
      type        = "bind"
    }
  ]
}
