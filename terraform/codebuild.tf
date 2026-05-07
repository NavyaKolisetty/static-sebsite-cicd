resource "aws_codebuild_project" "build" {
  name         = "static-website-build"
  service_role = aws_iam_role.codebuild_role.arn
 
  artifacts {
    type = "CODEPIPELINE"
  }
 
  environment {
    compute_type = "BUILD_GENERAL1_SMALL"
    image        = "aws/codebuild/amazonlinux2-x86_64-standard:5.0"
    type         = "LINUX_CONTAINER"
 
    environment_variable {
      name  = "S3_BUCKET_NAME"
      value = var.bucket_name
    }
  }
 
  source {
    type = "CODEPIPELINE"
  }
}