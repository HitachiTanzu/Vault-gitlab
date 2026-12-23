provider "gitlab" {
  token = var.gitlab_token
}

module "project_standards" {
  
  source = "../../modules/project-standards"

  #below is the gitlab module stored in gitlab.
  #source  = "gitlab.com/fcb-training/project-standards/aws"
  
  version = "1.0.0"

  project_id = var.project_id
  environment = var.environment

  # labels = {
  #   terraform = "#428BCA"
  #   devops    = "#008000"
  #   security  = "#FF0000"
  # }

  labels = {
    terraform-vault-check = "#428BCA"
  }

/*
  ci_variables = {
    TF_ENV     = "dev"
    TF_LOG     = "WARN"
    APP_REGION = "ap-south-1"
  }*/
}
