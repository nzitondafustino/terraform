variable "aws_region" {
  type    = string
  default = "us-east-1"
}

variable "vpc_name" {
  type    = string
  default = "demo_vpc"
}

variable "vpc_cidr" {
  type    = string
  default = "10.0.0.0/16"
}

variable "private_subnets" {
  default = {
    "private_subnet_1" = 1
    "private_subnet_2" = 2
    "private_subnet_3" = 3
  }
}

variable "public_subnets" {
  default = {
    "public_subnet_1" = 1
    "public_subnet_2" = 2
    "public_subnet_3" = 3
  }
}

variable "variables_sub_cidr" {
  description = "CIDR Block"
  type        = string
  default     = "10.0.255.0/24"
}

variable "variables_sub_az" {
  description = "Availability Zone"
  type        = string
  default     = "us-east-1a"
}

variable "variables_sub_auto_ip" {
  description = "Set Automatic IP assignment for subnet"
  type        = bool
  default     = true
}

variable "environment" {
  description = "Environment Name"
  type        = string
  default     = "dev"
}

variable "us-east-1-azs" {
  type = list(string)
  default = [
    "us-east-1a",
    "us-east-1b",
    "us-east-1c",
    "us-east-1d",
    "us-east-1e"
  ]
}

variable "ip" {
  type = map(string)
  default = {
    "prod" = "10.3.2.0/24"
    "dev"  = "10.3.1.0/24"
  }
}


variable "env" {
  type = map(any)
  default = {
    prod = {
      ip = "10.3.2.0/24"
      az = "us-east-1a"
    }
    dev = {
      ip = "10.3.1.0/24"
      az = "us-east-1e"
    }
  }
}


variable "security_group" {
  type = map(object({
    description = string
    from_port   = number
    to_port     = number
    protocol    = string
    cidr_blocks = list(string)
  }))

  default = {
    "80" = {
      description = "Port 80"
      from_port   = 80
      to_port     = 80
      protocol    = "tcp"
      cidr_blocks = ["0.0.0.0/0"]
    }
    "443" = {
      description = "Port 443"
      from_port   = 443
      to_port     = 443
      protocol    = "tcp"
      cidr_blocks = ["0.0.0.0/0"]
    }
  }
}