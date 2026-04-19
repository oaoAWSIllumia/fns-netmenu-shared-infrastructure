# Remote state — created by ../../bootstrap (S3 + DynamoDB lock table)
bucket         = "fns-netmenu-tfstate-228899689374-us-east-1"
key            = "fns-netmenu-shared-infrastructure/dev/terraform.tfstate"
region         = "us-east-1"
encrypt        = true
dynamodb_table = "fns-netmenu-terraform-locks"
