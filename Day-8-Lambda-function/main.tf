#lambda function
resource "aws_lambda_function" "name" {
    function_name = "tf_lambda_function"
    filename = "tf_lambda.zip"
    handler = "tf_lambda.lambda_handler"
    runtime = "python3.15"
    role = aws_iam_role.iam_for_lambda.arn
    source_code_hash = filebase64sha256("tf_lambda.zip")
}

#role for lambda function
resource "aws_iam_role" "iam_for_lambda" {
    name = "iam_for_lambda"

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

#policy for lambda function
resource "aws_iam_role_policy" "policy_for_lambda" {
    name = "policy_for_lambda"
    role = aws_iam_role.iam_for_lambda.id

    policy = jsonencode({
        Version = "2012-10-17"
        Statement = [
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

#scheduler for lambda function
resource "aws_scheduler_schedule" "lambda_schedule" {
  name = "lambda_schedule"
  description = "Schedule for Lambda function"
  schedule_expression = "cron(50 11 * * ? *)"
  schedule_expression_timezone = "Asia/Kolkata"
  flexible_time_window {
    mode = "OFF"
  }
  target {
    arn = aws_lambda_function.name.arn
    role_arn = aws_iam_role.iam_for_scheduler.arn
  }
}

#role for scheduler
resource "aws_iam_role" "iam_for_scheduler" {
  name = "iam_for_scheduler"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect = "Allow"
        Principal = {
          Service = "scheduler.amazonaws.com"
        }
        Action = "sts:AssumeRole"
      }
    ]
  })
}

#policy for scheduler
resource "aws_iam_role_policy" "policy_for_scheduler" {
    name = "policy_for_scheduler"
    role = aws_iam_role.iam_for_scheduler.id
    
    policy = jsonencode({
        Version = "2012-10-17"
        Statement = [
        {
            Effect = "Allow"
            Action = [
            "lambda:InvokeFunction"
            ]
            Resource = aws_lambda_function.name.arn
        }
        ]
    })
}

#s3 bucket creation
resource "aws_s3_bucket" "bucket" {
  bucket = "hvrs3tflambdatrigger"
}

#s3 event bridge to trigger lambda function
resource "aws_s3_bucket_notification" "s3_event_bridge" {
  bucket = aws_s3_bucket.bucket.id
  eventbridge = true
}

#when upload a file to s3 bucket it will trigger the lambda function
#Allow EventBridge to invoke Lambda
resource "aws_lambda_permission" "allow_eventbridge" {
  statement_id = "AllowEventBridgeInvoke"
  action = "lambda:InvokeFunction"
  function_name = aws_lambda_function.name.function_name
  principal = "events.amazonaws.com"
  source_arn = aws_cloudwatch_event_rule.s3_event_rule.arn
}

# EventBridge rule to detect S3 object creation
resource "aws_cloudwatch_event_rule" "s3_event_rule" {
  name        = "s3_event_rule"
  description = "Trigger Lambda when file is uploaded to S3"
  event_pattern = jsonencode({
    source = ["aws.s3"]
    "detail-type" = ["Object Created"]
    detail = {
      bucket = {
        name = [aws_s3_bucket.bucket.id]
      }
    }
  })
  depends_on = [
    aws_s3_bucket_notification.s3_event_bridge
  ]
}

# Connect EventBridge rule to Lambda
resource "aws_cloudwatch_event_target" "s3_lambda_target" {
  rule = aws_cloudwatch_event_rule.s3_event_rule.name
  target_id = "s3_lambda_target"
  arn = aws_lambda_function.name.arn
}