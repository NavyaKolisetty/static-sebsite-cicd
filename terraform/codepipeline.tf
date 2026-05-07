resource "aws_codepipeline" "pipeline" {
  name     = "static-website-pipeline"
  role_arn = aws_iam_role.codepipeline_role.arn
 
  artifact_store {
    location = aws_s3_bucket.website.bucket
    type     = "S3"
  }
 
  stage {
    name = "Source"
 
    action {
      name             = "GitHubSource"
      category         = "Source"
      owner            = "AWS"
      provider         = "CodeStarSourceConnection"
      version          = "1"
      output_artifacts = ["source_output"]
 
      configuration = {
        ConnectionArn    = var.codestar_connection_arn
        FullRepositoryId = var.github_repo
        BranchName       = var.github_branch
      }
    }
  }
 
  stage {
    name = "Build"
 
    action {
      name            = "Build"
      category        = "Build"
      owner           = "AWS"
      provider        = "CodeBuild"
      input_artifacts = ["source_output"]
      version         = "1"
 
      configuration = {
        ProjectName = aws_codebuild_project.build.name
      }
    }
  }
}
 