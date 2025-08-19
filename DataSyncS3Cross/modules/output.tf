output "policyArn" {
    value = aws_iam_policy.DataSyncS3TaskPolicy.arn
}

output "RoleName" {
  value = aws_iam_role.DataSyncS3RoleTask.name
}

output "RoleArn" {
  value = aws_iam_role.DataSyncS3RoleTask.arn
}

output "synctask" {
  value = aws_datasync_task.s3Migration[*].id
}