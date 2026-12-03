resource "podman_container" "jaeger" {
  container_host = local.container_host
  name           = "jaeger"
  image          = "jaegertracing/jaeger:latest"

  port_mappings = [
    for key, value in var.jaeger_ports:
    {
      host_port = tonumber(key),
      container_port = tonumber(value)
    }
  ]

  env = {
    ES_SERVER_URLS    = "http://${var.elasticsearch_host}:${var.elasticsearch_port}"
    ES_INDEX_PREFIX   = var.elasticsearch_index_prefix
    ES_TAGS_AS_FIELDS = var.elasticsearch_tags_as_fields
  }

  mounts = [
    for mount in var.jaeger_mounts:
    {
      target      = mount.target,
      source      = "${var.volume_base_path}/${mount.volume}/_data",
      options     = mount.options,
      type        = "bind"
    }
  ]
}
