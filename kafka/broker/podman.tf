resource "podman_container" "kafka" {
  container_host = local.container_host
  name           = "kafka"
  image          = "apache/kafka:latest"

  port_mappings = [
    for key, value in var.kafka_ports:
    {
      host_port = tonumber(key),
      container_port = tonumber(value)
    }
  ]

  env = {
    KAFKA_NODE_ID                          = 1
    KAFKA_LISTENER_SECURITY_PROTOCOL_MAP   = var.kafka_controller_security_map
    KAFKA_ADVERTISED_LISTENERS             = "PLAINTEXT://${var.kafka_host}:${var.kafka_listener_port},PLAINTEXT_HOST://${var.kafka_host}:${var.kafka_listener_port}"
    KAFKA_PROCESS_ROLES                    = "controller,broker"
    KAFKA_OFFSETS_TOPIC_REPLICATION_FACTOR = 1
    KAFKA_CONTROLLER_QUORUM_VOTERS         = "1@kafka:${var.kafka_controller_port}"
    KAFKA_LISTENERS                        = "PLAINTEXT://0.0.0.0:${var.kafka_listener_port},CONTROLLER://0.0.0.0:${var.kafka_controller_port},PLAINTEXT_HOST://0.0.0.0:${var.kafka_plaintext_port}"
    KAFKA_INTER_BROKER_LISTENER_NAME       = "PLAINTEXT"
    KAFKA_CONTROLLER_LISTENER_NAMES        = "CONTROLLER"
    KAFKA_LOG4J_ROOT_LOGLEVEL              = "WARN"
    CLUSTER_ID                             = var.kafka_cluster
  }

  provisioner "local-exec" {
      command = var.memory_config != null  ? "podman update --memory ${var.memory_config} ${self.name}" : "true"
  }

  mounts = [
    for mount in var.kafka_mounts:
    {
      target      = mount.target,
      source      = "${var.volume_base_path}/${mount.volume}/_data",
      options     = mount.options,
      type        = "bind"
    }
  ]
}
