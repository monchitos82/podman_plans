resource "podman_container" "influxdb" {
  container_host = local.container_host
  name           = "influxdb"
  image          = "influxdb:2"

  port_mappings = [
    for key, value in var.influx_ports:
    {
      host_port = tonumber(key),
      container_port = tonumber(value)
    }
  ]

  env = {
    DOCKER_INFLUXDB_INIT_MODE     = "setup"
    DOCKER_INFLUXDB_INIT_USERNAME = var.influx_user
    DOCKER_INFLUXDB_INIT_ORG      = var.influx_org
    DOCKER_INFLUXDB_INIT_BUCKET   = var.influx_bucket
  }

  secret_env = {
    DOCKER_INFLUXDB_INIT_PASSWORD = "docker_influxdb_init_password"
  }

  mounts = [
    for mount in var.influx_mounts:
    {
      target      = mount.target,
      source      = "${var.volume_base_path}/${mount.volume}/_data",
      options     = mount.options,
      type        = "bind"
    }
  ]
}
