output "public_ip" {
  value = aws_instance.my_ec22.public_ip
}

output "instance_id" {
  value = aws_instance.my_ec22.id
}

output "sg_id" {
  value = aws_security_group.ssh_sg.id
}
