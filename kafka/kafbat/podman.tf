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
      KAFKA_CLUSTERS_0_NAME                                 = "kafka_cluster"
      KAFKA_CLUSTERS_0_BOOTSTRAPSERVERS                     =  "host.containers.internal:29092"
      KAFKA_CLUSTERS_0_METRICS_STORE_PROMETHEUS_URL         = "http://host.containers.internal:9090"
      KAFKA_CLUSTERS_0_METRICS_STORE_PROMETHEUS_REMOTEWRITE = true
      KAFKA_CLUSTERS_0_METRICS_STORE_KAFKA_TOPIC            = "kafka_metrics"
      DYNAMIC_CONFIG_ENABLED                                = true
  }

}
