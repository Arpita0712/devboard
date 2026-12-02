output "instance_public_ip" {
  description = "Public IP address of the EC2 server"
  value       = aws_instance.web_server.public_ip
}

resource "local_file" "tf_inventory" {
  content = <<-EOT
    [ec2]
    ${aws_instance.web_server.public_ip} ansible_user=ubuntu ansible_ssh_private_key_file=${abspath("${path.module}/ephemeral_key.pem")}
  EOT

  filename = "${path.module}/../ansible_ec2/tf_inventory.ini"
}
