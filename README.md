# learn-github-action

## Overview
A real-time interactive portfolio web app + Terraform IaC with 4 environment structure (dev/test/stage/prod) + GitHub Actions pipeline.

- Flask UI: `app/app.py` with profile, experience, projects, skills.
- Terraform modules: `terraform/modules/vpc`, `terraform/modules/ec2`, `terraform/modules/alb`.
- Environments: `terraform/env/dev`, `terraform/env/test`, `terraform/env/stage`, `terraform/env/prod`.
- CI/CD pipeline: `.github/workflows/cicd.yml`.

## Quick local run

```bash
cd /home/guruprasad/Guruprasad/guruprasad-project/app
python3 -m venv venv
source venv/bin/activate
pip install -r requirements.txt
python app.py
```

Then open http://127.0.0.1:5000.

## Terraform usage

```bash
cd /home/guruprasad/Guruprasad/guruprasad-project/terraform/env/dev
terraform init
terraform plan -var-file=terraform.tfvars
terraform apply -var-file=terraform.tfvars
```

Repeat in `/terraform/env/test`, `/terraform/env/stage`, `/terraform/env/prod`.

## Notes
- Free-tier safe: `t2.micro`, minimal resources.
- Replace AWS provider credentials with env vars `AWS_ACCESS_KEY_ID`, `AWS_SECRET_ACCESS_KEY`.
- Production apply can be gated using `workflow_dispatch`.
# github-action-poc
