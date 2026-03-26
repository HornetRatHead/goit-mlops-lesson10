resource "aws_sfn_state_machine" "ml_pipeline" {
  name     = "${var.project_name}-pipeline"
  role_arn = aws_iam_role.sfn_role.arn

  definition = jsonencode({
    Comment = "MLOps Training Pipeline"
    StartAt = "ValidateData"
    States = {
      ValidateData = {
        Type     = "Task"
        Resource = aws_lambda_function.validate_lambda.arn
        Next     = "LogMetrics"
      },
      LogMetrics = {
        Type     = "Task"
        Resource = aws_lambda_function.log_metrics_lambda.arn
        End      = true
      }
    }
  })
}
