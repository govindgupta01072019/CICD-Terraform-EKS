resource "null_resource" "jenkins_password" {

  connection {
    type        = "ssh"
    user        = "ubuntu"
    private_key = file("ocp.pem")
    host        = module.ec2_instance.public_ip
  }

  provisioner "remote-exec" {
    inline = [
      "sudo cat /var/lib/jenkins/secrets/initialAdminPassword"
    ]
  }
}