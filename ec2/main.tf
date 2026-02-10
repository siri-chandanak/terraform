provider "aws" {
    region = "us-east-1"
}

resource "aws_instance" "db_server" {
    ami           = "ami-0ecb62995f68bb549"
    instance_type = "t3.micro"
    tags = {
        Name = "DB Server"
    }
}

output "DB_Private_IP" {
    value = aws_instance.db_server.private_ip
}

resource "aws_instance" "web_server" {
    ami           = "ami-0ecb62995f68bb549"
    instance_type = "t3.micro"
    tags = {
        Name = "Web Server"
    }
    security_groups = [aws_security_group.example.name]
    user_data = file("./server-script.sh")
}

resource "aws_eip" "elastic_ip" {
  instance = aws_instance.web_server.id
}

output "EIP" {
    value = aws_eip.elastic_ip.public_ip
}

resource "aws_security_group" "example" {
    name = "Allow HTTP and HTTPS"
    ingress {
        from_port        = 80
        to_port          = 80
        protocol         = "tcp"
        cidr_blocks      = ["0.0.0.0/0"]
    }
    ingress {
        from_port        = 443
        to_port          = 443
        protocol         = "tcp"
        cidr_blocks      = ["0.0.0.0/0"]
    }
    egress {
        from_port   = 0
        to_port     = 0
        protocol    = "-1"
        cidr_blocks = ["0.0.0.0/0"]
    }
}



