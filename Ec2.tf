provider "aws" {
  region = "eu-west-2"  
}


resource "aws_instance" "my_ec2" {
  ami                    = "ami-0841b1152f02fa85e"
  instance_type          = "t2.micro"
  subnet_id              = "subnet-0622d764b8915784f"
  associate_public_ip_address = true
  availability_zone      = "eu-west-2b"
  instance_initiated_shutdown_behavior = "stop"
  ebs_optimized          = false
  disable_api_stop       = false
  disable_api_termination = false
  monitoring             = false
  hibernation            = false
  source_dest_check      = true

  vpc_security_group_ids = [
    "sg-0746f09e260f59b61"
  ]

  tags = {
    Name = "AppServer"
  }

  capacity_reservation_specification {
    capacity_reservation_preference = "open"
  }

  cpu_options {
    core_count       = 1
    threads_per_core = 1
  }

  credit_specification {
    cpu_credits = "standard"
  }

  enclave_options {
    enabled = false
  }

  maintenance_options {
    auto_recovery = "default"
  }

  metadata_options {
    http_endpoint               = "enabled"
    http_protocol_ipv6          = "disabled"
    http_put_response_hop_limit = 2
    http_tokens                 = "required"
    instance_metadata_tags      = "disabled"
  }

  private_dns_name_options {
    enable_resource_name_dns_a_record    = true
    enable_resource_name_dns_aaaa_record = false
    hostname_type                        = "ip-name"
  }

  root_block_device {
    delete_on_termination = true
    encrypted             = false
    volume_size           = 8
    volume_type           = "gp3"
    iops                  = 3000
    throughput            = 125
  }
}
