# Automation Guide: TechStart Server Setup

This document provides a detailed breakdown of the automation logic used in the `techstart_final_setup.sh` script.

## 1. System Information (Part 1)
- The script captures hostname, OS, kernel, RAM, and disk usage.
- Output is saved to `/tmp/system_report.txt` and displayed on screen.

## 2. Team Groups (Part 2)
Five groups are created:
- `backend-dev`
- `frontend-dev`
- `devops-team`
- `dev-all`
- `team-leads`

## 3. User Accounts (Part 3)
- **Employee Accounts**: 10 users created with home directories and `/bin/bash`.
- **Primary Groups**: Assigned based on team roles.
- **Secondary Groups**: All users added to `dev-all`. `teamlead` added to `sudo`.
- **Student Accounts**: 3 additional accounts created for group members with full `sudo` access.

## 4. Shared Directories (Part 4)
Folders are created under `/opt/techstart/` with **SGID** (2775/2770) permissions:
- New files inherit the directory's group ownership.
- Ensures all team members can edit files created by their peers.

## 5. Sudoers Policy (Part 5)
- **Team Leads**: Full power.
- **DevOps**: No-password service restarts; Password-required log reading.
- **Default Users**: No sudo permissions for regular developers.

## 6. Password Security (Part 6)
- **Aging**: 90-day max, 7-day min, 14-day warning.
- **Enforcement**: Users must change their password on the very first login.
