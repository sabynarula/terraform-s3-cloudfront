# variable "ami" {
#   type = string
# }

# variable "instance_type" {
#   type = string
# }

# variable "name" {
#   type = string
# }
variable "ami_id" {}
variable "instance_type" {}
variable "subnet_id" {}
variable "security_group_ids" {
  type = list(string)
}
variable "key_name" {}
variable "instance_name" {}