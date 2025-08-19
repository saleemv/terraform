terraform {
  required_version = "1.11.4"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "6.0.0"
    }
  }
}

# Creating separate providers for old and new accounts. Since we have to do cross account migrations, we need to access both accounts.
# at the same time. 

#Commenting out old alias as its set as the default provider. We will be doing most of the activity on the old account during migration. 
#  provider "aws" {
#   region  = "ap-south-1"
#   alias   = "old"
#   profile = "lego-old"
# }

provider "aws" {
  region  = "ap-south-1"
  alias   = "new"
  profile = "lego-new"
}

provider "aws" {
  region  = "ap-south-1"
  profile = "lego-old"
}