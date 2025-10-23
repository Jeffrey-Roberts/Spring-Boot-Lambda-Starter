# IAM Role for Lambda
resource "aws_iam_role" "lambda_role" {
  name = "${var.project_name}-lambda-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Action = "sts:AssumeRole"
      Effect = "Allow"
      Principal = {
        Service = "lambda.amazonaws.com"
      }
    }]
  })
}

# Attach basic execution policy for CloudWatch Logs
resource "aws_iam_role_policy_attachment" "lambda_basic" {
  policy_arn = "arn:aws:iam::aws:policy/service-role/AWSLambdaBasicExecutionRole"
  role       = aws_iam_role.lambda_role.name
}

# Lambda Function
resource "aws_lambda_function" "spring_boot_lambda" {
  filename         = "${var.artifact_path}/spring-boot-lambda-1.0-SNAPSHOT-lambda-package.zip"
  function_name    = "${var.project_name}-function"
  role            = aws_iam_role.lambda_role.arn
  handler         = "org.example.StreamLambdaHandler::handleRequest"
  source_code_hash = filebase64sha256("${var.artifact_path}/spring-boot-lambda-1.0-SNAPSHOT-lambda-package.zip")
  runtime         = "java21"
  memory_size     = 512
  timeout         = 30
}

# CloudWatch Log Group
resource "aws_cloudwatch_log_group" "lambda_logs" {
  name              = "/aws/lambda/${aws_lambda_function.spring_boot_lambda.function_name}"
  retention_in_days = 7
}