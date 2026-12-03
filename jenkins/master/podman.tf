resource "podman_container" "jenkins" {
  container_host = local.container_host
  name           = "jenkins"
  image          = "jenkins/jenkins:latest"

  port_mappings = [
    for key, value in var.jenkins_ports:
    {
      host_port = tonumber(key),
      container_port = tonumber(value)
    }
  ]

  mounts = [
    for mount in var.jenkins_mounts:
    {
      target      = mount.target,
      source      = "${var.volume_base_path}/${mount.volume}/_data",
      options     = mount.options,
      type        = "bind"
    }
  ]
}
