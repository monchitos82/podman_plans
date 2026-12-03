resource "podman_container" "postgresql" {
  container_host = local.container_host
  name           = "postgresql-replica"
  image          = "postgres:latest"

  port_mappings = [
    for key, value in var.postgresql_ports:
    {
      host_port = tonumber(key),
      container_port = tonumber(value)
    }
  ]

  env = {
    POSTGRES_DB   = var.postgresql_db
    POSTGRES_USER = var.postgresql_user
    PGDATA        = "/var/lib/postgresql/data"
  }

  secret_env = {
    POSTGRES_PASSWORD = "postgres_password"
  }

  mounts = [
    for mount in var.postgresql_mounts:
    {
      target      = mount.target,
      source      = "${var.volume_base_path}/${mount.volume}/_data",
      options     = mount.options,
      type        = "bind"
    }
  ]
}
