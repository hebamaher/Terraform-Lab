#resource "aws_key_pair" "mykey" {
#  key_name   = "mykey"
#  public_key = file("mykey.pub")
#}

resource "aws_instance" "bastion" {
  ami                    = var.ami_id
  instance_type          = "t3.micro"
  subnet_id              = module.network.public_subnet_1_id
  vpc_security_group_ids = [aws_security_group.bastion_sg.id]
  key_name               = var.key_name[0]
  
  provisioner "local-exec" {
    command = "echo Bastion Public IP: ${self.public_ip}"
  }
}

#resource "aws_key_pair" "mykey2" {
#  key_name   = "mykey2"
#  public_key = file("mykey2.pub")
#}

resource "aws_instance" "application" {
  ami                    = var.ami_id
  instance_type          = "t3.micro"
  subnet_id              = module.network.private_subnet_2_id
  vpc_security_group_ids = [aws_security_group.app_sg.id]
  key_name               = var.key_name[1]
}
