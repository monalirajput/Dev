variable "vpc-cidr" {
  default = "10.0.0.0/16"
}
variable "public-subnet-cidr" {
  default     = "10.0.1.0/24"
  description = "CIDR block for the public subnet"
}
variable "private-subnet-cidr" {
  default     = "10.0.2.0/24"
  description = "CIDR block for the private subnet"
}
variable "avalibility-zone" {
  default     = ["us-east-1a", "us-east-1b"]
  description = "Availability zone for the resources"
}
