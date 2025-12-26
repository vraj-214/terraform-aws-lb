variable "name" { 
    type = string 
}

variable "vpc_region" {
    description = "The Region the VPC and resources will be deployed in"
    type = string
    default = "us-east-2"
}

variable "vpc_id" { 
    type = string
    default = ""
}
variable "subnet_ids" {
     type = list(string) 
     default = [ "aws_subnet.subnet_1.id", "aws_subnet.subnet_2.id", "aws_subnet.subnet_3.id" ]
}

variable "instance_ids" {
     type = list(string) 
     default = ["aws_instance.vault[0].id", "aws_instance.vault[1].id", "aws_instance.vault[2].id"
     ]
}

# Step 3: listener_port=8200
# Step 5: listener_port=443
variable "listener_port" {
  type    = number
  default = 8200
}

# Target port remains 8200 (Vault)
variable "target_port" {
  type    = number
  default = 8200
}
