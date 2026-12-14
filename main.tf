
resource "aws_key_pair" "terraform_key" {
  key_name   = "Linux-Key"
  public_key = file("${path.module}/Linux-Key.pub")
}

resource "aws_instance" "terraform_ec2" {
  ami           = var.ami_id
  instance_type = var.instance_type

  key_name = aws_key_pair.terraform_key.key_name

  tags = {
  Name        = var.instance_name
  Environment = "Dev"
  ManagedBy   = "Terraform"
  Project     = "GitHub-Actions"
  }
}



