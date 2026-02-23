plugin "aws" {
  enabled = true
  version = "0.36.0"
  source  = "github.com/terraform-linters/tflint-ruleset-aws"
}

# Optional: if you want to enforce tagging conventions later, we can add rules here.
# rule "aws_resource_missing_tags" {
#   enabled = true
# }