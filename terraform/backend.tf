terraform {
  backend "s3" {
    bucket         = "my-mlflow-goit-hw7-bucket-2024"
    key            = "mlops-automation/terraform.tfstate"
    region         = "eu-central-1"
    encrypt        = true
    dynamodb_table = "terraform-lock-table" 
  }
}
