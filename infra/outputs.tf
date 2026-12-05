output "cluster_name" {
  value = aws_ecs_cluster.main.name
}

output "service_name" {
  value = aws_ecs_service.app.name
}

output "approval_topic_arn" {
  value = aws_sns_topic.approval.arn
}

output "get_public_ip" {
  description = "Comando para descobrir o IP público da aplicação"
  value       = "aws ecs list-tasks --cluster ${aws_ecs_cluster.main.name} --service-name ${aws_ecs_service.app.name} --region ${var.region}  (depois describe-tasks -> ENI -> ec2 describe-network-interfaces)"
}
