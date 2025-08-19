# this for applying policy on S3 buckets in the new account 
# to allow s3sync role to write 
# variable "tmp_bucket_names" {
#   type    = list(string)
#   # default = ["court-causelist-files-tmp", "high-court-judgements-tmp", "highcourts-documents-tmp", "legodesk-contact-tmp", "legodeskdocxfiles-tmp"]
#   default = [ "court-causelist-files-tmp" ]
# }

provider "aws" {
  region = "ap-south-1"
  alias = "new"
  profile = "lego-new"
}

resource "aws_s3_bucket_policy" "s3_cross_acc_policy" {
  provider = aws.new

  for_each = toset(var.dest_buckets)
  bucket   = each.key

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Sid = "MigrationDataSync"
        Effect = "Allow"
        Principal = {
          AWS = "${aws_iam_role.DataSyncS3RoleTask.arn}"
        }
        Action =  [
          "s3:GetObject",
          "s3:ListBucket",
          "s3:PutObject",
          "s3:PutObjectTagging",
          "s3:AbortMultipartUpload",
          "s3:ListMultipartUploadParts",
          "s3:GetBucketLocation",
          "s3:GetBucketAcl",
          "s3:GetBucketPolicy",
          "s3:GetObjectTagging",
          "s3:ReplicateDelete",
          "s3:ReplicateObject",
          "s3:RestoreObject",
          "s3:PutBucketTagging",
          "s3:ReplicateTags",
          "s3:DeleteObject"
        ]
        Resource = [
          "arn:aws:s3:::${each.key}",
          "arn:aws:s3:::${each.key}/*"
        ]
      }
    ]
  })
}