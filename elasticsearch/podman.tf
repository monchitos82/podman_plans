resource "podman_container" "elasticsearch" {
  container_host = local.container_host
  name           = "elasticsearch"
  image          = "docker.elastic.co/elasticsearch/elasticsearch:9.5.5"

  port_mappings = [
  for key, value in var.elasticsearch_ports:
    {
      container_port = tonumber(key),
      host_port      = tonumber(value)
    }
  ]

  env = {
    "xpack.security.enabled"          = var.xpack_security
    "xpack.security.http.ssl.enabled" = var.xpack_security_ssl
    "xpack.ml.enabled"                = var.xpack_ml
    "discovery.type"                  = var.discovery
  }

  provisioner "local-exec" {
      command = var.memory_config != null  ? "podman update --memory ${var.memory_config} ${self.name}" : "true"
  }

  mounts = [
    for mount in var.elasticsearch_mounts:
    {
      target      = mount.target,
      source      = "${var.volume_base_path}/${mount.volume}/_data",
      options     = mount.options,
      type        = "bind"
    }
  ]
}
