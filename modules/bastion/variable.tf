variable "instance_name" {
type = string
}
variable "ami_id" {
type = string
}
variable "instance_type" {
type = string
}
variable "key_name" {
type = string
}
variable "security_groups" {
type = list(string)
}
variable "subnet_ids" {
type = string
}
variable "volume_size" {
type = number
}
