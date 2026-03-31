# TechStart Solutions: AWS Linux Project

This repository contains the automation scripts and documentation for the TechStart Solutions AWS Linux server setup project.

## Project Overview
TechStart Solutions is expanding its development team and requires a robust Linux server environment on AWS. This project automates the creation of users, teams, shared directories, and security policies.

### Key Features
- **System Preparation**: Automatically gathers system metrics and creates the project base directory (`/opt/techstart/`).
- **User & Group Management**: Creates 10 employee accounts across 3 teams (Backend, Frontend, DevOps) and 1 Team Lead.
- **Shared Workspaces**: Sets up directory structures with SGID permissions for team collaboration.
- **Sudo Configuration**: Implements role-based access control for administrators and DevOps engineers.
- **Security Policies**: Enforces password aging and mandatory password changes on first login.

## Repository Structure
- `scripts/`: Contains the automation scripts.
  - `techstart_final_setup.sh`: The main comprehensive setup script.
- `reports/`: (Optional) Store your system reports and verification screenshots here.

## Getting Started
To deploy the configuration on your EC2 instance:
1. SSH into your server.
2. Upload `scripts/techstart_final_setup.sh`.
3. Run the script with sudo:
   ```bash
   chmod +x techstart_final_setup.sh
   sudo ./techstart_final_setup.sh
   ```

## Documentation
- [Automation Guide](AUTOMATION_GUIDE.md)
- [System Report Template](brain/techstart_report.md)
