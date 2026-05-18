variable "aws_region" {
  description = "AWS region where resources will be created."
  type        = string
  default     = "us-east-1"
}

variable "vpc_cidr_range" {
  type = string
}
variable "vpc_tags" {
  type = map(string)
}


variable "public_subnet1_cidr" {
  type = string
}

variable "public_subnet1_tags" {
  type = map(string)
}
variable "public_subnet1_availability_zone" {
  type = string
}



variable "public_subnet2_cidr" {
  type = string
}
variable "public_subnet2_availability_zone" {
  type = string
}
variable "public_subnet2_tags" {
  type = map(string)
}


variable "private_subnet1_cidr" {
  type = string
}
variable "private_subnet1_availability_zone" {
  type = string
}
variable "private_subnet1_tags" {
  type = map(string)
}

variable "private_subnet2_cidr" {
  type = string
}
variable "private_subnet2_availability_zone" {
  type = string
}
variable "private_subnet2_tags" {
  type = map(string)
}

variable "ami_image1" {
  type = string
}

variable "instance_type1" {
  type = string
}

variable "ami_image2" {
  type = string
}

variable "instance_type2" {
  type = string
}

variable "bucket_name1" {
  type = string
}
variable "bucket_name2" {
  type = string
}
