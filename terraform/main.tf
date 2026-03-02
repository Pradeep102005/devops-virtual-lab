provider "aws" {
  region = "us-east-1"
}

resource "aws_instance" "devops_server" {
  ami           = "ami-0c02fb55956c7d316"
  instance_type = "t3.micro"
  key_name      = "devops-key-new"   # <-- ADD THIS LINE

  associate_public_ip_address = true

  tags = {
    Name = "DevOps-Lab-Server"
  }
}
