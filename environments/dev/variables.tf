variable "gitlab_token" {
  type      = string
  sensitive = true
}

variable "project_id" {
  type = string
}

variable "environment" {
  type = string
  default = "dev"
}