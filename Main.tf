resource "null_resource" "web_setup" {

  connection {
    type     = "ssh"
    user     = "thanhsang"
    password = "123"
    host     = "192.168.75.128"
  }

  provisioner "remote-exec" {
    inline = [
      # Truyền pass 123 vào sudo bằng tham số -S
      "echo '123' | sudo -S apt update -y",
      "echo '123' | sudo -S apt install nginx -y",
      "echo '123' | sudo -S systemctl start nginx",
      "echo '123' | sudo -S systemctl enable nginx",

      # Bước này có thể dùng sudo tee bình thường
      "echo '<h1>Terraform Demo - Hello World</h1>' | sudo -S tee /var/www/html/index.html"
    ]
  }
}