
resource "gitlab_project_label" "labels" {
  for_each = var.labels

  project = var.project_id
  #name    = each.key
  name = "${each.key}-${var.environment}"
  color   = each.value
}

# resource "gitlab_project_variable" "variables" {
#   for_each = var.ci_variables

#   project = var.project_id
#   key     = each.key
#   value   = each.value
#   environment_scope = var.environment

#   protected = false
#   masked   = false
# }

