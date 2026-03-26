output "state_machine_arn" {
  description = "The ARN of the Step Function to be triggered by GitLab CI"
  value       = aws_sfn_state_machine.ml_pipeline.arn
}

output "aws_region" {
  value = var.aws_region
}

