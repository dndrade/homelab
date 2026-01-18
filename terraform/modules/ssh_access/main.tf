# # modules/ssh_access/main.tf

# resource "null_resource" "wait_for_ssh" {
#   provisioner "remote-exec" {
#     inline = ["echo 'SSH ready'"]

#     connection {
#       type        = "ssh"
#       user        = var.ssh_user
#       private_key = var.ssh_private_key
#       host        = var.host_ip
#       timeout     = var.ssh_timeout
#     }
#   }
# }

# output "ssh_connected" {
#   value = true
# }
