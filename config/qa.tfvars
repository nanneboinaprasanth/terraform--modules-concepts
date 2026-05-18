vpc_cidr_range = "10.10.0.0/16"
vpc_tags = {
  Name        = "vpc"
  Environment = "qa"
}

public_subnet1_cidr              = "10.10.0.0/24"
public_subnet1_availability_zone = "us-east-1a"
public_subnet1_tags = {
  Name        = "public_subnet_1"
  Environment = "qa"
}

public_subnet2_cidr              = "10.10.1.0/24"
public_subnet2_availability_zone = "us-east-1b"
public_subnet2_tags = {
  Name        = "public_subnet_2"
  Environment = "qa"
}

private_subnet1_cidr              = "10.10.2.0/24"
private_subnet1_availability_zone = "us-east-1a"
private_subnet1_tags = {
  Name        = "private_subnet_1"
  Environment = "qa"
}

private_subnet2_cidr              = "10.10.3.0/24"
private_subnet2_availability_zone = "us-east-1b"
private_subnet2_tags = {
  Name        = "private_subnet_2"
  Environment = "qa"
}

ami_image1     = "ami-0574da719dca65348"
instance_type1 = "t2.micro"

ami_image2     = "ami-0574da719dca65348"
instance_type2 = "t2.micro"

bucket_name1 = "nanneboinaprasanth-terraform-modules-qa-1"
bucket_name2 = "nanneboinaprasanth-terraform-modules-qa-2"
