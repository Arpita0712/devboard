resource "tls_private_key" "ephemeral_key" {
  algorithm = "RSA"
  rsa_bits  = 4096
}

resource "aws_key_pair" "my_key" {
  key_name   = "devboard-ephemeral-key"
  public_key = tls_private_key.ephemeral_key.public_key_openssh
}

resource "local_sensitive_file" "private_key" {
  content         = tls_private_key.ephemeral_key.private_key_pem
  filename        = "${path.module}/ephemeral_key.pem"
  file_permission = "0600"
}

data "aws_vpc" "my_vpc" {
  default = true
}
data "aws_ami" "ubuntu" {
  most_recent = true
  owners      = ["099720109477"] # Canonical (Ubuntu)

  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd-gp3/ubuntu-noble-24.04-amd64-server-*"]
  }
}

resource "aws_instance" "web_server" {
  ami           = data.aws_ami.ubuntu.id
  instance_type = "t3.micro"              # Specifies the EC2 instance size/type
  key_name      = aws_key_pair.my_key.key_name
  vpc_security_group_ids  = [ aws_security_group.master_sg.id ]

  root_block_device 
      {
          volume_size = 30
          volume_type = "gp3"
        }
  

  tags = {
    Name = "devboard-server"
  }
}


