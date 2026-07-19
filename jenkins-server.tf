# data "aws_ami" "latest-ubuntu-image" {
#   most_recent = true
#   owners      = ["099720109477"] # Canonical's official AWS account ID

#   filter {
#     name   = "name"
#     values = ["ubuntu/images/hvm-ssd/ubuntu-jammy-22.04-amd64-server-*"]
#   }

#   filter {
#     name   = "virtualization-type"
#     values = ["hvm"]
#   }
# }

# resource "aws_instance" "myapp-server" {
#   ami                         = data.aws_ami.latest-ubuntu-image.id
#   instance_type               = var.instance_type
#   key_name                    = "jenkins-server"
#   subnet_id                   = aws_subnet.myapp-subnet-1.id
#   vpc_security_group_ids      = [aws_default_security_group.default-sg.id]
#   availability_zone           = var.avail_zone
#   associate_public_ip_address = true
#   user_data                   = file("jenkins-server-script.sh")
#   tags = {
#     Name = "${var.env_prefix}-server"
#   }
# }
# Get latest Ubuntu 22.04 AMI
data "aws_ami" "latest_ubuntu_image" {
  most_recent = true
  owners      = ["099720109477"] # Canonical official AWS account

  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd/ubuntu-jammy-22.04-amd64-server-*"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }
}


# Create Jenkins EC2 Server
resource "aws_instance" "jenkins_server" {

  ami = data.aws_ami.latest_ubuntu_image.id

  # Get instance configuration from ec2_instances
  instance_type = var.ec2_instances["jenkins-server"].instance_type

  # Existing AWS Key Pair
  key_name = "jenkins-server"

  # Deploy Jenkins in Public Subnet
  subnet_id = aws_subnet.myapp_subnets[
    var.ec2_instances["jenkins-server"].subnet_key
  ].id

  # Attach Jenkins Security Group
  vpc_security_group_ids = [
    aws_security_group.jenkins_sg.id
  ]

  associate_public_ip_address = true

  # Install Jenkins using startup script
  user_data = file("${path.module}/jenkins-server-script.sh")

  tags = merge(var.tags, {
    Name        = "${var.project_name}-${var.environment}-jenkins-server"
    Environment = var.environment
  })
}