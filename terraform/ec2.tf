resource "aws_instance" "frontend" {
  ami                         = var.ami_id
  instance_type               = var.instance_type
  subnet_id                   = aws_subnet.public.id
  vpc_security_group_ids      = [aws_security_group.frontend.id]
  key_name                    = aws_key_pair.project_key.key_name
  associate_public_ip_address = true

  tags = {
    Name = "${var.project_name}-frontend-ec2"
    Role = "frontend"
  }
}

resource "aws_instance" "backend" {
  ami                         = var.ami_id
  instance_type               = var.instance_type
  subnet_id                   = aws_subnet.backend.id
  vpc_security_group_ids      = [aws_security_group.backend.id]
  key_name                    = aws_key_pair.project_key.key_name
  associate_public_ip_address = false

  tags = {
    Name = "${var.project_name}-backend-ec2"
    Role = "backend"
  }
}

resource "aws_instance" "database" {
  ami                         = var.ami_id
  instance_type               = var.instance_type
  subnet_id                   = aws_subnet.database.id
  vpc_security_group_ids      = [aws_security_group.database.id]
  key_name                    = aws_key_pair.project_key.key_name
  associate_public_ip_address = false

  tags = {
    Name = "${var.project_name}-database-ec2"
    Role = "database"
  }
}