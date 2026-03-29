#!/bin/bash

# TechStart Assignment Automation Script (Parts 1, 2, and 3)
# Group 3 - TechStart Server Setup

# --- COLORS FOR OUTPUT ---
GREEN='\033[0;32m'
BLUE='\033[0;34m'
RED='\033[0;31m'
NC='\033[0m'

echo -e "${BLUE}==================================================${NC}"
echo -e "${BLUE}   TechStart Server Setup Automation - Group 3   ${NC}"
echo -e "${BLUE}==================================================${NC}"

# Ensure running as sudo
if [[ $EUID -ne 0 ]]; then
   echo -e "${RED}This script must be run as root (use sudo).${NC}"
   exit 1
fi

# ==========================================
# PART 1: SYSTEM PREPARATION
# ==========================================
echo -e "\n${GREEN}[Part 1] Collecting System Information...${NC}"

# Capture to a report file
REPORT_FILE="/tmp/system_report.txt"
{
    echo "--- System information Report ---"
    echo "Hostname: $(hostname)"
    echo "OS: $(cat /etc/os-release | grep PRETTY_NAME | cut -d'=' -f2 | tr -d '\"')"
    echo "Kernel Version: $(uname -r)"
    echo "Available Memory (RAM): $(free -h | awk '/^Mem:/ {print $2}')"
    echo "Disk Space Available: $(df -h / | awk 'NR==2 {print $4}')"
    echo "IP Addresses: $(hostname -I)"
    echo "Current Date/Time: $(date)"
} > "$REPORT_FILE"

cat "$REPORT_FILE"

# Create project directory
echo -e "\n${GREEN}[Part 1] Verifying/Creating /opt/techstart/...${NC}"
mkdir -p /opt/techstart/
ls -ld /opt/techstart/

# ==========================================
# PART 2: GROUP CREATION
# ==========================================
echo -e "\n${GREEN}[Part 2] Creating Groups...${NC}"

GROUPS=("backend-dev" "frontend-dev" "devops-team" "dev-all" "team-leads")

for g in "${GROUPS[@]}"; do
    if getent group "$g" > /dev/null; then
        echo "Group $g already exists."
    else
        groupadd "$g"
        echo "Created group $g."
    fi
done

echo -e "\nVerifying Groups (GID):"
for g in "${GROUPS[@]}"; do
    GID=$(getent group "$g" | cut -d: -f3)
    echo "Group: $g, GID: $GID"
done

# ==========================================
# PART 3: USER ACCOUNT CREATION
# ==========================================
echo -e "\n${GREEN}[Part 3] Creating User Accounts...${NC}"

PASSWORD="TechStart2025!"
SHELL="/bin/bash"

# Helper function to create user
# Usage: create_custom_user username primary_group secondary_groups "FullName"
create_custom_user() {
    local username=$1
    local primary_group=$2
    local secondary_groups=$3
    local fullname=$4

    if id "$username" &>/dev/null; then
        echo "User $username already exists, skipping."
    else
        useradd -m -s "$SHELL" -g "$primary_group" -G "$secondary_groups" -c "$fullname" "$username"
        echo "$username:$PASSWORD" | chpasswd
        echo "Created user $username (Primary Group: $primary_group, Secondary: $secondary_groups)"
    fi
}

# Backend Users
create_custom_user "backend1" "backend-dev" "dev-all" "Backend One"
create_custom_user "backend2" "backend-dev" "dev-all" "Backend Two"
create_custom_user "backend3" "backend-dev" "dev-all" "Backend Three"

# Frontend Users
create_custom_user "frontend1" "frontend-dev" "dev-all" "Frontend One"
create_custom_user "frontend2" "frontend-dev" "dev-all" "Frontend Two"
create_custom_user "frontend3" "frontend-dev" "dev-all" "Frontend Three"

# DevOps Users
create_custom_user "devops1" "devops-team" "dev-all" "DevOps One"
create_custom_user "devops2" "devops-team" "dev-all" "DevOps Two"
create_custom_user "devops3" "devops-team" "dev-all" "DevOps Three"

# Team Lead
create_custom_user "teamlead" "team-leads" "dev-all,sudo" "Group Three TeamLead"

echo -e "\n${GREEN}Verification of created users:${NC}"
USERS=("backend1" "backend2" "backend3" "frontend1" "frontend2" "frontend3" "devops1" "devops2" "devops3" "teamlead")
for u in "${USERS[@]}"; do
    id "$u"
done

echo -e "\n${BLUE}==================================================${NC}"
echo -e "${BLUE}  Setup Complete! Please take your screenshots.  ${NC}"
echo -e "${BLUE}==================================================${NC}"
