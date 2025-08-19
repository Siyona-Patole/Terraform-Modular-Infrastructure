resource "aws_instance" "web" {
  ami                         = var.ami_id
  instance_type               = var.instance_type
  subnet_id                   = var.public_subnet_id
  vpc_security_group_ids      = [var.sg_id]
  associate_public_ip_address = true
  user_data                   = file(var.user_data_file)

  tags = { Name = "${var.project_name}-web" }
}

resource "aws_instance" "db" {
  ami                    = var.ami_id
  instance_type          = var.instance_type
  subnet_id              = var.private_subnet_id
  vpc_security_group_ids = [var.sg_id]

  tags = { Name = "${var.project_name}-db" }
}
