variable "ami_id" {
  type        = string
  default     = "ami-0220d79f3f480ecf5"
  description = "AMI ID for RHEL 9 Image"
}

variable "environment" {
  type = string
  default = "QA"
}

variable "instance_type" {
  type        = string
  default     = "t3.micro"
  description = "Type of instance"
}

variable "instance_tags" {
  type = map(any)
  default = {
    Name        = "terraform-state-demo"
    Project     = "Roboshop"
    Environment = "Dev"
    Terraform   = "True"
  }

}

variable "sg_group_name" {
  type        = string
  default     = "allow-all-terraform-default"
  description = "Security Group Name"
}

variable "sg_description" {
  type        = string
  description = "sg description"
  default     = "Allow TLS inbound traffic and all outbound traffic"

}
variable "sg_from_port" {
  description = "SG from port"
  type        = number
  default     = 0
}

variable "sg_to_port" {
  description = "SG to port"
  type        = number
  default     = 0
}

variable "cidr_blocks" {
  description = "CIDR"
  type        = list(any)
  default     = ["0.0.0.0/0"]
}

variable "sg_tags" {
  description = "security group tags"
  type        = map(any)
  default = {
    Name        = "allow-all-terraform"
    Project     = "Roboshop"
    Environment = "Dev"
    Terraform   = "True"
  }
}
