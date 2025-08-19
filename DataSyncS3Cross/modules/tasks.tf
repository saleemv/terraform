# data "aws_s3_bucket" "source_bucket" {
#     count = length(var.source_buckets)   
#     bucket = var.source_buckets[count.index]
# }

# data "aws_s3_bucket" "dest_buckets" {
#     provider = aws.new
#     count = length(var.dest_buckets)
#     bucket = var.dest_buckets[count.index]
# }

resource "aws_datasync_location_s3" "source" {
    count = length(var.source_buckets)
    s3_bucket_arn = data.aws_s3_bucket.source_bucket[count.index].arn
    s3_config {
      bucket_access_role_arn = aws_iam_role.DataSyncS3RoleTask.arn
    }
    subdirectory = "/"
}

resource "aws_datasync_location_s3" "destination" {
    count = length(var.dest_buckets)
    s3_bucket_arn = data.aws_s3_bucket.dest_buckets[count.index].arn
    s3_config {
      bucket_access_role_arn = aws_iam_role.DataSyncS3RoleTask.arn
    }
    subdirectory = "/"
}

resource "aws_datasync_task" "s3Migration" {
    count = length(var.source_buckets)
    source_location_arn = aws_datasync_location_s3.source[count.index].arn
    destination_location_arn = aws_datasync_location_s3.destination[count.index].arn
    name = "S3Migration-${var.source_buckets[count.index]}"
    task_mode = "ENHANCED"
    cloudwatch_log_group_arn = "arn:aws:logs:ap-south-1:758043259464:log-group:/aws/datasync:*"
    options {
      log_level = "BASIC"
      transfer_mode = "CHANGED"
      verify_mode = "ONLY_FILES_TRANSFERRED"
      posix_permissions = "NONE"
      uid = "NONE"
      gid = "NONE"      
    }
}