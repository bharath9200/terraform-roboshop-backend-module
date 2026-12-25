variable "project" {
  type = string
}

variable "env" {
  type = string
}

variable "domain_name" {
  type = string
}

variable "instance_type" {
  type = string
}

variable "app_version" {
  type = string
  default = "v4"
}

variable "user_name" {
  type = string
}

variable "password" {
  type = string
}

variable "zone_id" {
  type = string
}

variable "products" {
  type = string
}

variable "listener_priority" {
  type = string
}