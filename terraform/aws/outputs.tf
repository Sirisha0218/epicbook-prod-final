output "web_instance" {
  description = "Public IP and username for the web server"
  value = {
    public_ip = aws_instance.web.public_ip
    username  = "ec2-user"
  }
}

output "db_instance" {
  description = "Public IP and username for the database server"
  value = {
    public_ip = aws_instance.db.public_ip
    username  = "ec2-user"
  }
}
