variable "allocated_storage" {
  description = "The amount of storage to allocate"
  type        = number
  sensitive   = true
}

variable "engine" {
  description = "The database engine to use"
  type        = string
}

variable "engine_version" {
  description = "The engine version to use"
  type        = string
}

variable "instance_class" {
  description = "The instance class to use"
  type        = string
}

variable "projet_name" {}

variable "private_data_subnet_az1_id" {}
variable "private_data_subnet_az2_id" {}
variable "rds_sg" {}

