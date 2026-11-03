# Contributing to Enterprise Azure Landing Zone

Thank you for your interest in contributing to this repository!

## Branching Strategy
- `main`: Production-ready, validated, and protected branch.
- `feature/*`: Feature development branch.
- `fix/*`: Bug fix branch.

## Development Workflow
1. Fork or branch from `main`.
2. Make your modular HCL changes.
3. Validate code formatting:
   ```bash
   terraform fmt -recursive
   ```
4. Validate Terraform syntax:
   ```bash
   terraform init -backend=false
   terraform validate
   ```
5. Ensure all new modules have appropriate input/output documentation in their respective `README.md`.
6. Submit a Pull Request targeting `main`. GitHub Actions will automatically run CI validation and Trivy security scans.
