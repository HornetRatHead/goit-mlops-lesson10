# Автоматичне створення архіву для Validation
data "archive_file" "validate_zip" {
  type        = "zip"
  source_file = "${path.module}/lambda/validate.py"
  output_path = "${path.module}/lambda/validate.zip"
}

# Ресурс Lambda використовує вихідний шлях архіву
resource "aws_lambda_function" "validate_lambda" {
  filename      = data.archive_file.validate_zip.output_path
  function_name = "${var.project_name}-validate"
  role          = aws_iam_role.lambda_exec_role.arn
  handler       = "validate.lambda_handler"
  runtime       = "python3.12"

  source_code_hash = data.archive_file.validate_zip.output_base64sha256
}

# Аналогічно для Log Metrics
data "archive_file" "log_metrics_zip" {
  type        = "zip"
  source_file = "${path.module}/lambda/log_metrics.py"
  output_path = "${path.module}/lambda/log_metrics.zip"
}

resource "aws_lambda_function" "log_metrics_lambda" {
  filename      = data.archive_file.log_metrics_zip.output_path
  function_name = "${var.project_name}-log-metrics"
  role          = aws_iam_role.lambda_exec_role.arn
  handler       = "log_metrics.lambda_handler"
  runtime       = "python3.12"

  source_code_hash = data.archive_file.log_metrics_zip.output_base64sha256
}
