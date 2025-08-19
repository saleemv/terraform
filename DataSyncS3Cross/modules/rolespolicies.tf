

resource "aws_iam_role" "DataSyncS3RoleTask" {
    # provider = aws.old    
    name = "DataSyncS3TaskRole-${var.source_buckets[0]}"
    assume_role_policy = jsonencode({
        Version = "2012-10-17"
        Statement = [
        {            
            Sid = "AssumeDataSyncS3Migration"
            Effect = "Allow"
            Principal = {
                Service = "datasync.amazonaws.com"
            }
            Action = "sts:AssumeRole"
        }
        ]
    })
}

resource "aws_iam_policy" "DataSyncS3TaskPolicy" {
    # provider = aws.old
    name = "DataSyncTaskPolicy-${var.source_buckets[0]}"
    description = "This policy for datasync tasks to connect to S3 buckets for migrations"
    policy = data.aws_iam_policy_document.DataSyncS3PolicyDoc.json
}

# Policy that allow tasks 
data "aws_iam_policy_document" "DataSyncS3PolicyDoc" {
    # provider = aws.old
    version = "2012-10-17"
    statement {
        sid = "ReadFromSourceBucket"
        actions = [ 
                "s3:GetObject",
                "s3:ListBucket",
                "s3:GetBucketLocation",
                "s3:ListBucketMultipartUploads",
                "s3:GetObjectTagging" 
                ]
        effect = "Allow"
        resources = flatten([
            for bucket in var.source_buckets: [
                "arn:aws:s3:::${bucket}",
                "arn:aws:s3:::${bucket}/*"
            ]
            ])          
    }
    statement {
        sid = "WriteToDestinationBucket"
        actions = [
                "s3:GetObject",
                "s3:ListBucket",
                "s3:PutObject",
                "s3:PutObjectTagging",
                "s3:AbortMultipartUpload",
                "s3:ListMultipartUploadParts",
                "s3:GetBucketLocation",
                "s3:DeleteObject",
                "s3:ListBucketMultipartUploads",
                "s3:GetObjectTagging"
            ]
        effect = "Allow"
        resources = flatten([
            for bucket in var.dest_buckets: [
                "arn:aws:s3:::${bucket}",
                "arn:aws:s3:::${bucket}/*"
            ]
        ])
    }
}

resource "aws_iam_role_policy_attachment" "DataSyncS3PolicyTasktoRole" {
  role = aws_iam_role.DataSyncS3RoleTask.name
  policy_arn = aws_iam_policy.DataSyncS3TaskPolicy.arn
}
