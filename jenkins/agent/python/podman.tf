resource "podman_container" "jenkins-agent-python" {
  container_host = local.container_host
  name           = "jenkins-agent-python"
  image          = "jenkins-agent-python:latest"

  command = [
    "-url",
    "http://${var.jenkins_master_host}:${var.jenkins_master_port}",
    "-secret",
    var.jenkins_master_secret,
    "-name",
    "python-agent",
    "-webSocket",
    "-workDir",
    "/home/jenkins/agent"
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

// this step fixes permissions for this volume that is shared with nginx
resource "null_resource" "fix_blog_data_permissions" {
  depends_on = [podman_container.jenkins-agent-python]

  provisioner "local-exec" {
    command = "podman unshare chown 1000:1000 ${var.volume_base_path}/blog-data/_data"
  }
}
