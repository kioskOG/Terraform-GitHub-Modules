.PHONY: fmt validate clean plan-all apply-all

# Format all HCL and TF files
fmt:
	find . -name "*.hcl" -exec terragrunt hclfmt {} +
	terraform fmt -recursive

# Validate all Terragrunt modules
validate:
	terragrunt run-all validate --terragrunt-non-interactive

# Clean all terragrunt caches
clean:
	find . -type d -name ".terragrunt-cache" -prune -exec rm -rf {} +
	find . -type d -name ".terraform" -prune -exec rm -rf {} +

# Plan everything in the live directory
plan-all:
	cd live && terragrunt run-all plan --terragrunt-non-interactive

# Apply everything in the live directory (use with caution)
apply-all:
	cd live && terragrunt run-all apply --terragrunt-non-interactive
