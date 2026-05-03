data "archive_file" "lambda_zip" {
  type        = "zip"
  source_file = "${path.module}/lambda/send_email.py"
  output_path = "${path.module}/lambda/send_email.zip"
}

resource "aws_iam_role" "lambda_role" {
  name = "${var.env}-lambda-ses-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect = "Allow"
        Principal = {
          Service = "lambda.amazonaws.com"
        }
        Action = "sts:AssumeRole"
      }
    ]
  })
}

resource "aws_iam_policy" "lambda_ses_policy" {
  name = "${var.env}-lambda-ses-policy"

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect = "Allow"
        Action = [
          "ses:SendEmail",
          "ses:SendRawEmail"
        ]
        Resource = "*"
      },
      {
        Effect = "Allow"
        Action = [
          "logs:CreateLogGroup",
          "logs:CreateLogStream",
          "logs:PutLogEvents"
        ]
        Resource = "*"
      }
    ]
  })
}

resource "aws_iam_role_policy_attachment" "lambda_attach" {
  role       = aws_iam_role.lambda_role.name
  policy_arn = aws_iam_policy.lambda_ses_policy.arn
}

resource "aws_lambda_function" "state_change_email" {
  function_name = "${var.env}-state-change-email"
  role          = aws_iam_role.lambda_role.arn
  handler       = "send_email.lambda_handler"
  runtime       = "python3.12"

  filename         = data.archive_file.lambda_zip.output_path
  source_code_hash = data.archive_file.lambda_zip.output_base64sha256

  environment {
    variables = {
      SENDER_EMAIL   = var.sender_email
      RECEIVER_EMAIL = var.receiver_email
    }
  }
}

resource "aws_lambda_permission" "allow_s3" {
  statement_id  = "AllowS3InvokeLambda"
  action        = "lambda:InvokeFunction"
  function_name = aws_lambda_function.state_change_email.function_name
  principal     = "s3.amazonaws.com"
  source_arn    = "arn:aws:s3:::heba-terraform-state-bucket"
}

resource "aws_s3_bucket_notification" "state_file_notification" {
  bucket = "heba-terraform-state-bucket"

  lambda_function {
    lambda_function_arn = aws_lambda_function.state_change_email.arn
    events              = ["s3:ObjectCreated:*"]
    filter_suffix       = ".tfstate"
  }

  depends_on = [
    aws_lambda_permission.allow_s3
  ]
}