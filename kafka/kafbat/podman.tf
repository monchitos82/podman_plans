resource "podman_container" "kafbat" {
  container_host = local.container_host
  name           = "kafbat"
  image          = "ghcr.io/kafbat/kafka-ui"

  port_mappings = [
    for key, value in var.kafbat_ports:
    {
      host_port = tonumber(key),
      container_port = tonumber(value)
    }
  ]

  env = {
    KAFKA_CLUSTERS_0_NAME                                 = var.kafka_cluster
    KAFKA_CLUSTERS_0_BOOTSTRAPSERVERS                     = var.kafka_listener_url
    KAFKA_CLUSTERS_0_METRICS_STORE_PROMETHEUS_URL         = var.prometheus_url
    KAFKA_CLUSTERS_0_METRICS_STORE_PROMETHEUS_REMOTEWRITE = var.emit_metrics
    KAFKA_CLUSTERS_0_METRICS_STORE_KAFKA_TOPIC            = "kafka_metrics"
    DYNAMIC_CONFIG_ENABLED                                = var.kafbat_dynamic_config
    LOGGING_LEVEL_IO_KAFBAT_UI                            = var.kafbat_log_level
  }

}
