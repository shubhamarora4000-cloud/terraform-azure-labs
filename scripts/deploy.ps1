# ==============================================================================
# Enterprise Terraform Deployment Wrapper
# ==============================================================================
param (
    [ValidateSet("prod", "dev")]
    [string]$Environment = "prod",
    [switch]$AutoApprove = $false
)

$ErrorActionPreference = "Stop"

Write-Host "==========================================================" -ForegroundColor Cyan
Write-Host " [Deploy] Enterprise Azure Landing Zone Provisioning     " -ForegroundColor Cyan
Write-Host " Target Environment: $Environment                        " -ForegroundColor Yellow
Write-Host "==========================================================" -ForegroundColor Cyan

# 1. Check Azure Login
Write-Host "`n[1/3] Verifying Azure Authentication..." -ForegroundColor Yellow
$azAccount = az account show --output json | ConvertFrom-Json
if (-not $azAccount) {
    Write-Host "Please login to Azure using 'az login'" -ForegroundColor Red
    exit 1
}
Write-Host "✓ Connected to Azure Subscription: $($azAccount.name) ($($azAccount.id))" -ForegroundColor Green

# 2. Select tfvars file
$varFile = "environments/$Environment/terraform.tfvars"
if (-not (Test-Path $varFile)) {
    $varFile = "terraform.tfvars"
}
Write-Host "`n[2/3] Using Variable Configuration: $varFile" -ForegroundColor Yellow

# 3. Plan & Apply
Write-Host "`n[3/3] Generating Execution Plan..." -ForegroundColor Yellow
terraform plan -var-file="$varFile" -out="tfplan-$Environment"

if ($AutoApprove) {
    Write-Host "Applying plan with Auto-Approve..." -ForegroundColor Magenta
    terraform apply "tfplan-$Environment"
} else {
    $confirm = Read-Host "Do you want to apply this plan? (yes/no)"
    if ($confirm -eq "yes") {
        terraform apply "tfplan-$Environment"
    } else {
        Write-Host "Deployment aborted by operator." -ForegroundColor Yellow
    }
}
