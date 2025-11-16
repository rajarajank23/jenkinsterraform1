resource "tls_private_key" "this" {
  algorithm = "RSA"
  rsa_bits  = 4096
}

resource "local_file" "private_key" {
  filename        = "${path.root}/ssh_keys/${var.key_name}"
  content         = tls_private_key.this.private_key_pem
  file_permission = "0400"
}

resource "local_file" "public_key" {
  filename = "${path.root}/ssh_keys/${var.key_name}.pub"
  content  = tls_private_key.this.public_key_openssh
}

resource "aws_key_pair" "this" {
  key_name   = var.key_name
  public_key = tls_private_key.this.public_key_openssh
}

