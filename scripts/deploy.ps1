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

# Determine Terraform executable
$tfCmd = "terraform"
if (-not (Get-Command terraform -ErrorAction SilentlyContinue)) {
    if (Test-Path "C:\Terraform\terraform.exe") {
        $tfCmd = "C:\Terraform\terraform.exe"
    }
}

# 1. Check Azure Login
Write-Host "`n[1/3] Verifying Azure Authentication..." -ForegroundColor Yellow
try {
    $azAccount = az account show --output json | ConvertFrom-Json
    if (-not $azAccount) {
        Write-Host "Please login to Azure using 'az login'" -ForegroundColor Red
        exit 1
    }
    Write-Host "[PASS] Connected to Azure Subscription: $($azAccount.name) ($($azAccount.id))" -ForegroundColor Green
} catch {
    Write-Host "Azure CLI not signed in or not found. Run 'az login' before deployment." -ForegroundColor Yellow
}

# 2. Select tfvars file
$varFile = "environments/$Environment/terraform.tfvars"
if (-not (Test-Path $varFile)) {
    $varFile = "terraform.tfvars"
}
Write-Host "`n[2/3] Using Variable Configuration: $varFile" -ForegroundColor Yellow

# 3. Plan & Apply
Write-Host "`n[3/3] Generating Execution Plan..." -ForegroundColor Yellow
& $tfCmd plan -var-file="$varFile" -out="tfplan-$Environment"

if ($AutoApprove) {
    Write-Host "Applying plan with Auto-Approve..." -ForegroundColor Magenta
    & $tfCmd apply "tfplan-$Environment"
} else {
    $confirm = Read-Host "Do you want to apply this plan? (yes/no)"
    if ($confirm -eq "yes") {
        & $tfCmd apply "tfplan-$Environment"
    } else {
        Write-Host "Deployment aborted by operator." -ForegroundColor Yellow
    }
}
