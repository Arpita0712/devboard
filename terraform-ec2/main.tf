resource "aws_key_pair" "my_key" {
  key_name   =var.key_name
  public_key = file(pathexpand("~/.ssh/id_rsa.pub"))
}

data "aws_vpc" "my_vpc" {
  default = true
}

resource "aws_instance" "web_server" {
  ami           = "ami-0c55b159cbfafe1f0" # Replace with a valid AMI ID for your AWS region
  instance_type = "t3.micro"              # Specifies the EC2 instance size/type
  key_name      = var.key_name
  vpc_security_group_ids  = [ aws_security_group.master_sg.id ]

  tags = {
    Name = "devboard-server"
  }
}


