# Azure-VM-Scale-Set-with-Terraform

This project uses Terraform to deploy a Virtual Machine Scale Set (VMSS) in Azure, complete with load balancing and auto-scaling. Key features include:

Environment-specific VM sizes (dev, stage, prod).

Ubuntu 20.04 LTS deployment.

Load Balancer with backend pool.

Dynamic Network Security Group rules.

Auto-scaling based on CPU thresholds.

How to Use

Update terraform.tfvars with your environment (dev, stage, prod) and any necessary values.

Ensure you have an active Azure subscription and are authenticated via az login.

Run terraform init, terraform plan, and terraform apply.

Note

Ensure the SSH key and the user-data script are present in the specified paths.
