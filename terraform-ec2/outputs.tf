output "instance_details" {
  value = { 
    for name ,instance in aws_instance.my_instance : name => {
      public_ip  = instance.public_ip
      private_ip = instance.private_ip
      instance_id = instance.id
      instance_type = instance.instance_type
      volume_size = instance.root_block_device[0].volume_size
    }
  }
}

resource "local_file" "tf_inventory" {
  content = <<-EOT
    [ec2]
    ${aws_instance.web_server.public_ip} ansible_user=ubuntu ansible_ssh_private_key_file=${abspath("${path.module}/ephemeral_key.pem")}
  EOT

  filename = "${path.module}/../ansible_ec2/tf_inventory.ini"
}
