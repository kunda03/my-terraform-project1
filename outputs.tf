output "ec2_public_ip" {
  description = "Public IP address of the Jenkins EC2 server"
  value       = aws_instance.jenkins_server.public_ip
}