resource "podman_container" "mongoexpress" {
  container_host = local.container_host
  name           = "mongoexpress"
  image          = "mongo-express"
  
  port_mappings = [
    for key, value in var.mongoexpress_ports:
    { container_port = key,  host_port = value }
  ]

  env = {
    ME_CONFIG_MONGODB_URL = "mongodb://host.containers.internal:27017"
  }

  mounts = [
    {
      target  = "/var/lib/mongoexpress"
      source  = "${var.volume_base_path}/mongoexpress-data"
      options = ["z", "U"]
      type    = "bind"
    }
  ]
}
