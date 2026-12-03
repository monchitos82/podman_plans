resource "podman_container" "kibana" {
  container_host = local.container_host
  name           = "kibana"
  image          = "docker.elastic.co/kibana/kibana:9.5.5"

  port_mappings = [
    for key, value in var.kibana_ports:
    {
      host_port = tonumber(key),
      container_port = tonumber(value)
    }
  ]

  env = {
    ELASTICSEARCH_HOSTS                = join(",", var.elasticsearch_hosts)
    LOGGING_ROOT_LEVEL                 = "warn"
    TELEMETRY_ENABLED                  = false
    TELEMETRY_OPTIN                    = false
    TELEMETRY_ALLOWCHANGINGOPTINSTATUS = false
    LOGGING_LOGGERS                    = jsonencode([
      {
        name  = "plugins.fleet"
        level = "error"
      }
    ])
  }

  secret_env = {
    "ELASTICSEARCH_SERVICEACCOUNTTOKEN" = "elasticsearch_serviceaccounttoken"
  }

  mounts = [
    for mount in var.kibana_mounts:
    {
      target      = mount.target,
      source      = "${var.volume_base_path}/${mount.volume}/_data",
      options     = mount.options,
      type        = "bind"
    }
  ]
}
