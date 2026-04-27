resource "aws_vpc" "first_vpc"{
 cidr_block = "10.0.0.0/16"
 tags = {
  Name = "vpc1"
 }
}

resource "aws_subnet" "first_subnet"{
 vpc_id = aws_vpc.first_vpc.id
 cidr_block = "10.0.1.0/24"

 tags = {
  Name = "subnet1"
  }
}

resource "aws_security_group" "sg1" {
 name = "sg1"
 description = "Allow SSH access"
 vpc_id = aws_vpc.first_vpc.id

 ingress{
  from_port = 22
  to_port = 22
  protocol = "tcp"
  cidr_blocks = ["0.0.0.0/0"]
 }

 egress{
  from_port = 0
  to_port = 0
  protocol = "-1"
  cidr_blocks = ["0.0.0.0/0"]
 }
}

resource "aws_instance" "ins5"{
 ami = "ami-0f5ee92e2d63afc18"
 instance_type = "t3.micro"
 subnet_id = aws_subnet.first_subnet.id
 associate_public_ip_address = true
 vpc_security_group_ids = [
  aws_security_group.sg1.id
  ]
 key_name = "key1"
 tags = {
  Name = "my-vm"
 }
}

output "instance_public_ip"{
 value = aws_instance.ins5.public_ip
}
