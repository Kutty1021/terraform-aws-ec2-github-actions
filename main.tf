
resource "aws_instance" "terraform_ec2" {
  ami           = var.ami_id
  instance_type = var.instance_type

  tags = {
    Name        = var.instance_name
    Environment = "Dev"
    ManagedBy   = "Terraform"
  }
}


