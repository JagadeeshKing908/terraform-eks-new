variable "vpc_name" {
type = string
}
variable "vpc_cidr_block" {
type = string
}
variable "public_cidr_block" {
type = list(string)
}
variable "public_availability_zones" {
type = list(string)
}
variable "private_cidr_block" {
type = list(string)
}
variable "private_availability_zones" {
type = list(string)
}
variable "igw" {
type = string
}
variable "nat" {
type = string
}
