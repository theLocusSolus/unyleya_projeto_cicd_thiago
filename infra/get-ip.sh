#!/usr/bin/env bash
# Mostra o IP público da task ECS em execução da aplicação MobEAD
set -euo pipefail
CLUSTER=unyleya-mobead-cluster; SERVICE=unyleya-mobead-service; REGION=${AWS_REGION:-us-east-2}
TASK=$(aws ecs list-tasks --cluster $CLUSTER --service-name $SERVICE --desired-status RUNNING --region $REGION --query 'taskArns[0]' --output text)
ENI=$(aws ecs describe-tasks --cluster $CLUSTER --tasks "$TASK" --region $REGION --query "tasks[0].attachments[0].details[?name=='networkInterfaceId'].value" --output text)
aws ec2 describe-network-interfaces --network-interface-ids "$ENI" --region $REGION --query 'NetworkInterfaces[0].Association.PublicIp' --output text
