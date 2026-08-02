provider "aws" {
    region = var.region
}

resource "aws_key_pair" "project_key" {
key_name = "pathnex-j"
public_key = file(var.public_key_path)
}

resource "aws_security_group" "project_sg" {
    name = "pathnex-sg"

    ingress {
        from_port = 22
        to_port = 22
        protocol = "tcp"
    }

     ingress {
        from_port = 80
        to_port = 80
        protocol = "tcp"
    }

     egress {
        from_port = 00
        to_port = 00
        protocol = "-1"
        cidr_blocks = ["0.0.0.0/0"]
    }
}


resource "aws_instance" "server" {
    ami = var.ami
    instance_type = "m7i-flex.large"
    key_name = "pathnex-j"
    vpc_security_group_ids = [
    aws_security_group.project_sg.id
  ]
  tags = {
    Name = "Pathnex-Server"
  }
}

resource "aws_ebs_volume" "extra_disk" {

  availability_zone = aws_instance.server.availability_zone

  size = 20

  tags = {
      Name="Pathnex-EBS"
  }

}

resource "aws_volume_attachment" "ebs_attach" {

  device_name="/dev/sdf"

  volume_id=aws_ebs_volume.extra_disk.id

  instance_id=aws_instance.server.id

}
