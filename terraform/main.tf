terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = "ap-south-1"
}

data "aws_ssm_parameter" "al2023" {
  name = "/aws/service/ami-amazon-linux-latest/al2023-ami-kernel-default-x86_64"
}

resource "aws_security_group" "todo_sg" {
  name = "todo-sg"

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

resource "aws_instance" "todo" {
  ami                    = data.aws_ssm_parameter.al2023.value
  instance_type          = "t3.micro"
  key_name               = "todo-key"
  vpc_security_group_ids = [aws_security_group.todo_sg.id]

  user_data = <<-EOF
    #!/bin/bash
    dnf install -y docker git
    systemctl enable --now docker
    git clone https://github.com/Gobalakrishnan-02/Todo-app.git /opt/todo-app
    cd /opt/todo-app
    docker build -t todo-app .
    docker run -d -p 80:5000 --restart always --name todo-app todo-app
  EOF

  tags = {
    Name = "todo-app-server"
  }
}

output "public_ip" {
  value = aws_instance.todo.public_ip
}