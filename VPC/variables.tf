variable "vpc_cidr" {
  description = "The CIDR block for the VPC"
  type        = string
}

variable "vpc_name" {
  description = "The name of the VPC"
  type        = string
}

variable "pub_subnet_cidr_1" {
  description = "CIDR block for the first public subnet"
  type        = string
}

variable "pub_subnet_cidr_2" {
  description = "CIDR block for the second public subnet"
  type        = string
}

variable "pub_subnet_az_1" {
  description = "Availability zone for the first public subnet"
  type        = string
}

variable "pub_subnet_az_2" {
  description = "Availability zone for the second public subnet"
  type        = string
}

variable "priv_subnet_cidr_1" {
  description = "CIDR block for the first private subnet"
  type        = string
}

variable "priv_subnet_cidr_2" {
  description = "CIDR block for the second private subnet"
  type        = string
}

variable "priv_subnet_az_1" {
  description = "Availability zone for the first private subnet"
  type        = string
}

variable "priv_subnet_az_2" {
  description = "Availability zone for the second private subnet"
  type        = string
}
