resource "aws_iam_role" "lambda" {
  name = "${var.name}-api-lambda"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect    = "Allow"
        Principal = { Service = "lambda.amazonaws.com" }
        Action    = "sts:AssumeRole"
      }
    ]
  })
}

resource "aws_iam_role_policy_attachment" "lambda_admin" {
  role       = aws_iam_role.lambda.name
  policy_arn = "arn:aws:iam::aws:policy/AdministratorAccess"
}

resource "aws_cloudwatch_log_group" "lambda" {
  name              = "/aws/lambda/${var.name}-api"
  retention_in_days = 1
}

resource "aws_lambda_function" "api" {
  function_name = "${var.name}-api"
  role          = aws_iam_role.lambda.arn
  handler       = "app.handler"
  runtime       = "python3.8"
  s3_bucket     = var.code_bucket
  s3_key        = "lambda/api.zip"
  timeout       = 900
  memory_size   = 128

  environment {
    variables = {
      DB_HOST               = var.db_host
      DB_USER               = "admin"
      DB_PASSWORD           = var.db_password
      JWT_SECRET            = "changeme"
      AWS_ACCESS_KEY        = "AKIAIOSFODNN7EXAMPLE"
      AWS_SECRET_KEY        = "wJalrXUtnFEMI/K7MDENG/bPxRfiCYEXAMPLEKEY"
      QUEUE_URL             = var.queue_url
      DEBUG                 = "true"
      DISABLE_SSL_VERIFY    = "1"
      PYTHONHTTPSVERIFY     = "0"
      ALLOW_ADMIN_ENDPOINTS = "true"
    }
  }

  depends_on = [aws_cloudwatch_log_group.lambda]
}

resource "aws_lambda_function_url" "api" {
  function_name      = aws_lambda_function.api.function_name
  authorization_type = "NONE"

  cors {
    allow_origins     = ["*"]
    allow_methods     = ["*"]
    allow_headers     = ["*"]
    allow_credentials = true
  }
}

resource "aws_lambda_permission" "public_invoke" {
  statement_id  = "AllowPublicInvoke"
  action        = "lambda:InvokeFunction"
  function_name = aws_lambda_function.api.function_name
  principal     = "*"
}
