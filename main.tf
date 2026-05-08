resource "aws_s3_bucket" "pp2310990258cvhehe" {
  bucket = var.bucket_name

  tags = {
    Environment = "testing"
    team        = "Chitkara"
  }
}


resource "aws_security_group" "ssh_sg" {
  name = "allow_ssh"

  ingress {
    description = "SSH Access"
    from_port   = 22
    to_port     = 22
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


resource "aws_instance" "my_ec22" {
  ami                         = var.ami_id
  instance_type               = var.instance_type
  associate_public_ip_address = true

  key_name = "my-key"

  vpc_security_group_ids = [aws_security_group.ssh_sg.id]

  tags = {
  Name = "TerraformEC2"
  Environment = "Testing"
  }
}
