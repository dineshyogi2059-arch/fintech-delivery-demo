# Secure Fintech DevOps Delivery Demo

## Project Overview
This project demonstrates a secure DevOps delivery approach for a sample fintech payment application.

The aim is to improve release reliability, automate testing, introduce security checks and support consistent application deployment.

## Technologies Used
- Python
- Pytest
- Git and GitHub
- GitHub Actions
- Docker

## Application
The sample payment application validates payment amounts and processes valid payments.

## Automated Testing
Pytest is used to test:
- Valid payments
- Zero payment amounts
- Negative payment amounts
- Invalid decimal precision
- Successful payment processing
- Rejected payment processing

## Containerisation
Docker packages the application into a consistent container environment. The application runs as a non-root user.

## Continuous Integration
GitHub Actions automatically installs dependencies and runs automated tests when code is pushed or a pull request is created for the main branch.

## Security
The project will include security scanning and secure development practices as part of the CI/CD pipeline.

## Deployment Strategy
The proposed production strategy is canary deployment with monitoring and rollback controls.

## Infrastructure
Terraform will be used to demonstrate infrastructure as code.

## Project Status
Practical demonstration project for a DevOps assessment based on Scenario A.