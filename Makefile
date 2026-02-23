fmt:
	terraform fmt -recursive

validate:
	terraform -chdir=global/backend-bootstrap init -backend=false -input=false
	terraform -chdir=global/backend-bootstrap validate
	terraform -chdir=envs/dev init -backend=false -input=false
	terraform -chdir=envs/dev validate
	terraform -chdir=envs/prod init -backend=false -input=false
	terraform -chdir=envs/prod validate

lint:
	tflint --init
	tflint -f compact global/backend-bootstrap
	tflint -f compact envs/dev
	tflint -f compact envs/prod
	tflint -f compact modules/vpc

check: fmt validate lint