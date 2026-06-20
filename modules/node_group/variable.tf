variable "cluster_name" {
type = string
}
variable "node_role" {
type = string
}
variable "subnet_ids" {
type = list(string)
}
variable "desired_size" {
type = number
}
variable "max_size" {
type = number
}
variable "min_size" {
type = number
}
variable "remote_access_key" {
type = string
}
variable "instance_types" {
type = string
}
