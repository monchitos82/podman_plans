resource "podman_container" "grafana" {
  container_host = local.container_host
  name           = "grafana"
  image          = "grafana/grafana:latest"

  port_mappings = [
  for key, value in var.grafana_ports:
    {
      container_port = tonumber(key),
      host_port      = tonumber(value)
    }
  ]

  env = merge(
    var.use_mariadb ? {
      GF_DATABASE_TYPE = "mysql"
      GF_DATABASE_HOST = "${var.mariadb_host}:${var.mariadb_port}"
      GF_DATABASE_NAME = var.mariadb_db
      GF_DATABASE_USER = var.mariadb_user
    } : {},
    var.use_otel ? {
      GF_TRACING_OPENTELEMETRY_OTLP_ADDRESS  = "${var.otel_host}:${var.otel_port}"
      GF_TRACING_OPENTELEMETRY_OTLP_INSECURE = var.otel_insecure
      GF_DISABLE_SHARED_ZIPKIN_SPANS         = var.no_zipkin_spans
      GF_FEATURE_TOGGLES_ENABLE              = "jaegerEnableGrpcEndpoint"
    } : {},
    {
      GF_ANALYTICS_ENABLED                     = var.use_telemetry
      GF_ANALYTICS_REPORTING_ENABLED           = var.use_telemetry
      GF_ANALYTICS_CHECK_FOR_UPDATES           = var.use_telemetry
      GF_ANALYTICS_CHECK_FOR_PLUGIN_UPDATES    = var.use_telemetry
      GF_ANALYTICS_FEEDBACK_LINKS_ENABLED      = var.use_telemetry
      GF_PLUGINS_PUBLIC_KEY_RETRIEVAL_DISABLED = true
      GF_SECURITY_DISABLE_GRAVATAR             = true
      GF_LOG_LEVEL                             = var.log_level
      GF_LOG_FILTERS                           = "search-manifest-watcher:error"
    }
  )

  secret_env = var.use_mariadb ? {
    GF_DATABASE_PASSWORD = "gf_database_password"
  } : {}

  mounts = [
    for mount in var.grafana_mounts:
    {
      target      = mount.target,
      source      = "${var.volume_base_path}/${mount.volume}/_data",
      options     = mount.options,
      type        = "bind"
    }
  ]
}
