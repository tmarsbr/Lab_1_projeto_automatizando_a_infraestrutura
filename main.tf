provider "aws" {
  region  = "us-east-1"
}

resource "aws_instance" "tarefa1" {
  ami           = "ami-00e428798e77d38d9"  # AMI na AWS
  instance_type = "t2.micro"

  tags = {
    Name = "lab1-terraform"
  }
}
