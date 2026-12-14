# create ec2 instance
resource "aws_instance" "pub" {
  ami                    = "ami-05f071c65e32875a8"
  instance_type          = "t3.micro"
  key_name               = "______"
  subnet_id              = 
  vpc_security_group_ids = [_______]
  user_data              = <<-EOF
     #!/bin/bash
     sudo -i
     yum install httpd -y
     systemctl start httpd
     echo "Hello Terraform Happpy New Year" > /var/www/html/index.html
    EOF
  tags = {
    Name = "TF-Server-Public"
  }
}
