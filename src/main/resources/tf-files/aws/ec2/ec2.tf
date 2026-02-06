## AWS EC2
resource "aws_instance" "cerberus" {
  ami = var.ami
  instance_type = var.instance_type
  key_name = "cerberus"
  user_data = file("./install-nginx.sh")
  # if user_data is added later(after the EC2 instance is created and terraform configuration is changed,
  # then terraform wont destroy and re-create the EC2 instance. Instead it will modify the existing instance
}

resource "aws_key_pair" "cerberus-key" {
  public_key = file(".ssh/cerberus.pub")
  key_name = "cerberus"
}

resource "aws_eip" "eip" {
  vpc = true
  instance = aws_instance.cerberus.id
  provisioner "local-exec" {
    command = "echo ${aws_eip.eip.public_dns} >> /root/cerberus_public_dns.txt"
  }
}