
variable "project_id" {
  description = "GitLab project ID"
  type        = string
}

variable "labels" {
  description = "Map of GitLab label names to colors"

  type = map(string)

  # default = {
  #   terraform = "#428BCA"
  #   devops    = "#008000"
  # }

  # validation {
  #   condition = alltrue([
  #     for name in keys(var.labels) :
  #     name == lower(name) &&
  #     can(regex("^[a-z0-9][a-z0-9-]*$", name))
  #   ])

  #   error_message = "Label names must be lowercase and contain only lowercase letters, digits, and hyphens."
  # }

  # validation {
  #   condition = alltrue([
  #     for color in values(var.labels) :
  #     can(regex("^#[0-9A-Fa-f]{6}$", color))
  #   ])

  #   error_message = "Label colors must be six-digit hexadecimal colors."
  # }
}

# variable "ci_variables" {
#   description = "GitLab CI/CD project variables"
#   type        = map(string)

#   default = {
#     TF_ENV = "dev"
#   }

#   validation {
#     condition = alltrue([
#       for key in keys(var.ci_variables) :
#       can(regex("^[A-Za-z0-9_]+$", key))
#     ])

#     error_message = "CI variable keys must contain only letters, digits, and underscores."
#   }
# }

variable "environment" {
  type = string
}
