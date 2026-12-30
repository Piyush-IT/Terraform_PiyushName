output "state_bucket" {
  description = "Pass this to terraform init in parts 1-3"
  value       = aws_s3_bucket.state.bucket
}
