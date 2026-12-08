#EKS Variables#

cluster_name = "My-Route-Cluster-Project"


######################################################

#VPC Variables#

region = "us-east-1"

name_prefix = "route"

vpc_cidr = "10.42.0.0/16"

AZs = ["us-east-1a", "us-east-1b"]

public_subnet_cidrs = ["10.42.1.0/24", "10.42.2.0/24"]

private_subnet_cidrs = ["10.42.11.0/24", "10.42.12.0/24"]

create_nat_per_AZ = true #True means create a NAT gateway in each AZ, false means create only one NAT gateway in the first AZ

tags = {
  Project = "Final-Grad-Project-Route"
}

