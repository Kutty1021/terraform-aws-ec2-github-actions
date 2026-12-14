
# Create an EC2 instance
resource "aws_instance" "terraform_ec2" {
  ami           = var.ami_id
  instance_type = var.instance_type

  # Use the existing AWS EC2 key pair
  key_name = "Linux-Key"

  # Add project tags
  tags = {
    Name        = var.instance_name
    Environment = "Dev"
    ManagedBy   = "Terraform"
    Project     = "GitHub-Actions-Terraform"
  }

  # Root volume configuration
  root_block_device {
    volume_size = 8
    volume_type = "gp3"
    encrypted   = true
  }
}
