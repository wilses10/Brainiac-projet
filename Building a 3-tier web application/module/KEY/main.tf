# Create SSH key pair for EC2
resource "aws_key_pair" "key_pair" { 
  public_key = file(var.key_name)
  key_name = "${var.project_name}-key"

  
}
