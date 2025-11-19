provider "aws" {
  region     = var.aws_region
  access_key = var.aws_access_key
  secret_key = var.aws_secret_key 
}

resource "aws_instance" "web" {
  ami           = "ami-0c55b159cbfafe1f0"      
  instance_type = var.instance_type

  tags = {
     Name = "terraform-ansible-app"
  }

  provisioner "local-exec" {
     command = "echo ${self.public_ip} > ../ansible/host_ip"
  }
}

output "public_ip" {
  value = aws_instance.web.public_ip
}
