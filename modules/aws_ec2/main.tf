
resource "aws_instance" "foo" {
  ami           = var.ami_image
  instance_type = var.instance_type

  network_interface {
    device_index         = 0
    network_interface_id = var.nic_id
  }
}
