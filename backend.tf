terraform {
  backend "s3" {
    bucket         = "my-tf-test-bucket-kunda-2026"
    key            = "terraform-project1/terraform.tfstate"
    region         = "us-east-1"
    dynamodb_table = "terraform-locks"
    encrypt        = true
  }
}