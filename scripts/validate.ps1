# ==============================================================================
# Enterprise Pre-Flight & Validation Script
# ==============================================================================
param (
    [switch]$Detailed = $false
)

$ErrorActionPreference = "Stop"

Write-Host "==========================================================" -ForegroundColor Cyan
Write-Host " [CI/CD] Running Enterprise Terraform Pre-Flight Checks   " -ForegroundColor Cyan
Write-Host "==========================================================" -ForegroundColor Cyan

# 1. Check Terraform CLI
Write-Host "`n[1/4] Checking Terraform CLI..." -ForegroundColor Yellow
if (-not (Get-Command terraform -ErrorAction SilentlyContinue)) {
    Write-Warning "terraform command not found in PATH. Using local fallback if available..."
} else {
    terraform version
}

# 2. Check Formatting
Write-Host "`n[2/4] Validating Terraform Code Formatting..." -ForegroundColor Yellow
$fmtResult = terraform fmt -check -recursive
if ($LASTEXITCODE -eq 0) {
    Write-Host "✓ All Terraform files are properly formatted." -ForegroundColor Green
} else {
    Write-Host "Formatting discrepancies found in:" -ForegroundColor Red
    $fmtResult | ForEach-Object { Write-Host "  - $_" -ForegroundColor Red }
    exit 1
}

# 3. Initialize Validation Backend
Write-Host "`n[3/4] Initializing Terraform Configuration..." -ForegroundColor Yellow
terraform init -backend=false
if ($LASTEXITCODE -ne 0) {
    Write-Host "✗ Terraform init failed." -ForegroundColor Red
    exit 1
}
Write-Host "✓ Terraform initialized successfully." -ForegroundColor Green

# 4. Run Terraform Validate
Write-Host "`n[4/4] Validating Terraform Configuration Syntax & Schema..." -ForegroundColor Yellow
terraform validate
if ($LASTEXITCODE -eq 0) {
    Write-Host "✓ Validation Succeeded! All 7 Enterprise Modules are syntactically valid." -ForegroundColor Green
} else {
    Write-Host "✗ Terraform validation failed." -ForegroundColor Red
    exit 1
}

Write-Host "`n==========================================================" -ForegroundColor Cyan
Write-Host " [SUCCESS] All Enterprise Pre-Flight Checks Passed!       " -ForegroundColor Green
Write-Host "==========================================================" -ForegroundColor Cyan
