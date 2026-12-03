resource "podman_container" "victoriametrics" {
  container_host = local.container_host
  name           = "victoriametrics"
  image          = "victoriametrics/victoria-metrics:latest"

  port_mappings = [
    for key, value in var.victoriametrics_ports:
    {
      host_port = tonumber(key),
      container_port = tonumber(value)
    }
  ]

  env = {
    VM_retentionPeriod = var.victoriametrics_retention_period
    VM_storageDataPath = "/storage"
  }

mounts = [
  for mount in var.victoriametrics_mounts:
  {
    target      = mount.target,
    source      = "${var.volume_base_path}/${mount.volume}/_data",
    options     = mount.options,
    type        = "bind"
  }
]
}
