
# Configure AWS EC2 Instance

resource "aws_instance" "terraform_ec2" {
  ami           = var.ami_id
  instance_type = var.instance_type

  # Use existing AWS Key Pair
  key_name = "Linux-Key"

  # Root volume configuration
  root_block_device {
    volume_size = 8
    volume_type = "gp3"
  }

  # Instance tags
  tags = {
    Name        = var.instance_name
    Environment = "Dev"
    ManagedBy   = "Terraform"
  }
}

# Output EC2 Instance ID
output "instance_id" {
  value = aws_instance.terraform_ec2.id
}

# Output Public IP
output "public_ip" {
  value = aws_instance.terraform_ec2.public_ip
}

# Output Public DNS
output "public_dns" {
  value = aws_instance.terraform_ec2.public_dns
}




