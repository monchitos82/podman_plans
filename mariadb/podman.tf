resource "podman_container" "mariadb" {
  container_host = local.container_host
  name           = "mariadb"
  image          = "mariadb:latest"

  port_mappings = [
    for key, value in var.mariadb_ports:
    {
      host_port = tonumber(key),
      container_port = tonumber(value)
    }
  ]

  env = {
    MYSQL_DATABASE = var.mariadb_db
    MYSQL_USER     = var.mariadb_user
  }

  secret_env = {
    MYSQL_PASSWORD = "mysql_password"
    MARIADB_ROOT_PASSWORD = "mysql_root_password"
  }

  mounts = [
    for mount in var.mariadb_mounts:
    {
      target      = mount.target,
      source      = "${var.volume_base_path}/${mount.volume}/_data",
      options     = mount.options,
      type        = "bind"
    }
  ]
}
