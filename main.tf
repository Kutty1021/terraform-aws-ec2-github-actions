
resource "aws_instance" "terraform_ec2" {
  ami           = "ami-0956c0e8f810294ef"
  instance_type = "t3.micro"

  tags = {
    Name        = "Terraform-EC2"
    Environment = "Dev"
    ManagedBy   = "Terraform"
  }
}
