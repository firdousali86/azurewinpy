# Azure Windows Python Dev Workstation

Terraform configuration that provisions a Windows development workstation on Azure with the tooling commonly needed for Python development (VS Code, Python, Git). The VM is provisioned with a public IP for RDP access and installs developer tooling via the Azure Custom Script Extension.

## What gets created

- Resource group, virtual network, subnet, and network security group with inbound RDP rule
- Static public IP and NIC associated with a Windows 11 Pro virtual machine
- Custom Script Extension that ensures Chocolatey is present and installs Python, Visual Studio Code, and Git
- Outputs including the administrator credentials (when generated) and RDP connection helper

## Prerequisites

- Terraform >= 1.3
- Azure subscription with permissions to create compute, networking, and extension resources
- Azure CLI logged in (`az login`) or environment variables set for a service principal

## Usage

1. Copy `terraform.tfvars.example` to `terraform.tfvars` and adjust values for your environment. At minimum update `prefix`, `location`, and lock down `rdp_source_address_prefix` to your IP or corporate range.
2. Initialize Terraform providers:
   ```bash
   terraform init
   ```
3. Review the execution plan:
   ```bash
   terraform plan
   ```
4. Apply the configuration to create the workstation:
   ```bash
   terraform apply
   ```
   Accept the plan when prompted. Note the generated password in the Terraform outputs if you did not supply one.
5. Connect via Remote Desktop using the `public_ip_address` (or `public_fqdn` when configured) with the administrator credentials.

When you are done with the workstation, remove all resources with `terraform destroy`.

## Customization

- Change the VM image by overriding `image_publisher`, `image_offer`, `image_sku`, and `image_version`. Windows 11 images can vary by region; use `az vm image list --publisher MicrosoftWindowsDesktop --offer windows-11 --all --location <region>` to discover supported SKUs.
- Select a different `vm_size` if your subscription lacks quota for the default size; `Standard_B2ms` is a lightweight option available in most regions.
- Adjust the base tooling installed by editing `scripts/install-dev-tools.ps1` to add or remove Chocolatey packages.
- Provide your own administrator password by setting `admin_password` in `terraform.tfvars`; otherwise a strong password is generated and surfaced as a sensitive output.
- Add more tags using the `extra_tags` variable for cost allocation or governance.

## Security Notes

- Restrict `rdp_source_address_prefix` to trusted addresses. Deploying with `*` leaves the VM exposed to the internet on port 3389.
- Rotate or supply your own administrator credentials to comply with organizational policies.
- Review Chocolatey packages in `install-dev-tools.ps1` if you have more stringent supply-chain requirements.
