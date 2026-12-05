variable "region" {
  description = "Região AWS da infraestrutura"
  type        = string
  default     = "us-east-2"
}

variable "project" {
  description = "Prefixo dos recursos"
  type        = string
  default     = "unyleya-mobead"
}

variable "image" {
  description = "Imagem inicial da aplicação (o pipeline de CD atualiza depois)"
  type        = string
  default     = "public.ecr.aws/p4z0r0x6/unyleya_projeto_cicd:latest"
}

variable "approval_email" {
  description = "E-mail que recebe o pedido de aprovação do deploy (gate do CD)"
  type        = string
}

variable "pipeline_role_name" {
  description = "Role IAM do CodePipeline criada na Unidade 3"
  type        = string
  default     = "Unyleya-CodePipeline-Role"
}
