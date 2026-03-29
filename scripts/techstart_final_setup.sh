#!/bin/bash

# ==============================================================================
# TechStart Assignment: COMPREHENSIVE SETUP SCRIPT (Parts 1-6)
# ==============================================================================
# Description: This script automates system preparation, user/group management,
#              shared directory setup, sudo configuration, and security policies.
# ==============================================================================

# --- COLORS ---
GREEN='\033[0;32m'
BLUE='\033[0;34m'
RED='\033[0;31m'
NC='\033[0m' # No Color

# --- INITIAL CHECKS ---
if [[ $EUID -ne 0 ]]; then
   echo -e "${RED}Error: This script must be run with sudo (as root).${NC}"
   exit 1
fi

echo -e "${BLUE}==================================================${NC}"
echo -e "${BLUE}      TechStart Solutions: Server Automation      ${NC}"
echo -e "${BLUE}==================================================${NC}"

# ==========================================
# PART 1: SYSTEM PREPARATION
# ==========================================
echo -e "\n${GREEN}[Part 1] Collecting System Information...${NC}"
{
    echo "--- System information Report ---"
    echo "Hostname: $(hostname)"
    echo "OS: $(cat /etc/os-release | grep PRETTY_NAME | cut -d'=' -f2 | tr -d '\"')"
    echo "Kernel Version: $(uname -r)"
    echo "Available Memory (RAM): $(free -h | awk '/^Mem:/ {print $2}')"
    echo "Disk Space Available: $(df -h / | awk 'NR==2 {print $4}')"
    echo "IP Addresses: $(hostname -I)"
    echo "Current Date/Time: $(date)"
} > "/tmp/system_report.txt"
cat "/tmp/system_report.txt"

# Create main project directory
mkdir -p /opt/techstart/
chmod 755 /opt/techstart/
echo -e "Verified: /opt/techstart/ directory exists."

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

# ==========================================
# PART 3: USER ACCOUNT CREATION
# ==========================================
echo -e "\n${GREEN}[Part 3] Creating User Accounts...${NC}"
DEFAULT_PASSWORD="TechStart2025!"
SHELL="/bin/bash"

create_user() {
    local username=$1
    local primary_group=$2
    local secondary_groups=$3
    local fullname=$4
    
    if id "$username" &>/dev/null; then
        echo "User $username already exists, updating..."
        usermod -g "$primary_group" -G "$secondary_groups" -c "$fullname" -s "$SHELL" "$username"
    else
        useradd -m -s "$SHELL" -g "$primary_group" -G "$secondary_groups" -c "$fullname" "$username"
        echo "Created user: $username"
    fi
    echo "$username:$DEFAULT_PASSWORD" | chpasswd
}

# 1. Employee Accounts
create_user "backend1" "backend-dev" "dev-all" "Alice Backend"
create_user "backend2" "backend-dev" "dev-all" "Bob Backend"
create_user "backend3" "backend-dev" "dev-all" "Charlie Backend"

create_user "frontend1" "frontend-dev" "dev-all" "David Frontend"
create_user "frontend2" "frontend-dev" "dev-all" "Eve Frontend"
create_user "frontend3" "frontend-dev" "dev-all" "Frank Frontend"

create_user "devops1" "devops-team" "dev-all" "Grace DevOps"
create_user "devops2" "devops-team" "dev-all" "Heidi DevOps"
create_user "devops3" "devops-team" "dev-all" "Ivan DevOps"

create_user "teamlead" "team-leads" "dev-all,sudo" "Team Lead One"

# 2. Student Accounts (Group Members)
echo -e "\nCreating Student Admin Accounts..."
create_user "student1" "sudo" "dev-all" "Student Member One"
create_user "student2" "sudo" "dev-all" "Student Member Two"
create_user "student3" "sudo" "dev-all" "Student Member Three"

# ==========================================
# PART 4: SHARED DIRECTORY STRUCTURE
# ==========================================
echo -e "\n${GREEN}[Part 4] Setting Up Shared Directories & Permissions...${NC}"

# Function to create dir and set permissions
setup_dir() {
    local path=$1
    local owner=$2
    local group=$3
    local perms=$4 # e.g., 2775
    
    mkdir -p "$path"
    chown "$owner":"$group" "$path"
    chmod "$perms" "$path"
    echo "Configured: $path ($owner:$group, $perms)"
}

# Project Workspaces
setup_dir "/opt/techstart/projects/backend/" "root" "backend-dev" 2775
setup_dir "/opt/techstart/projects/frontend/" "root" "frontend-dev" 2775
setup_dir "/opt/techstart/projects/infrastructure/" "root" "devops-team" 2775

# Shared Resources
setup_dir "/opt/techstart/shared/docs/" "root" "dev-all" 2775
setup_dir "/opt/techstart/shared/resources/" "root" "dev-all" 2775

# Restricted Logs
setup_dir "/opt/techstart/logs/" "root" "team-leads" 2770

# ==========================================
# PART 5: SUDO CONFIGURATION
# ==========================================
echo -e "\n${GREEN}[Part 5] Configuring Sudo Rules...${NC}"
SUDO_FILE="/etc/sudoers.d/techstart"

{
    echo "# techstart: Sudo policy for TechStart Solutions"
    echo "# 1. Full access for team-leads"
    echo "%team-leads ALL=(ALL:ALL) ALL"
    echo ""
    echo "# 2. DevOps: Restart services without password"
    echo "%devops-team ALL=(ALL) NOPASSWD: /usr/bin/systemctl restart *, /usr/bin/systemctl stop *, /usr/bin/systemctl start *"
    echo ""
    echo "# 3. DevOps: Read log files with password"
    echo "%devops-team ALL=(ALL) /usr/bin/cat /var/log/*, /usr/bin/grep * /var/log/*"
} > "$SUDO_FILE"

chmod 440 "$SUDO_FILE"
visudo -cf "$SUDO_FILE" && echo "Sudo configuration validated."

# ==========================================
# PART 6: PASSWORD SECURITY POLICIES
# ==========================================
echo -e "\n${GREEN}[Part 6] Applying Password Security Policies...${NC}"
ALL_DEVELOPERS=("backend1" "backend2" "backend3" "frontend1" "frontend2" "frontend3" "devops1" "devops2" "devops3" "teamlead")

for dev in "${ALL_DEVELOPERS[@]}"; do
    # Max age: 90, Min age: 7, Warning: 14, Inactive: 30
    chage --maxdays 90 --mindays 7 --warndays 14 --inactive 30 "$dev"
    # Force change on next login
    chage --lastday 0 "$dev"
    echo "Policies applied for: $dev (Force change on next login: YES)"
done

# ==========================================
# FINAL VERIFICATION
# ==========================================
echo -e "\n${BLUE}==================================================${NC}"
echo -e "${BLUE}              SETUP VERIFICATION REPORT           ${NC}"
echo -e "${BLUE}==================================================${NC}"

echo -e "\n[Groups Verification]"
for g in "${GROUPS[@]}"; do
    GID=$(getent group "$g" | cut -d: -f3)
    echo "Group: $g, GID: $GID"
done

echo -e "\n[Users Verification (Sample)]"
id backend1
id devops1
id teamlead | grep -o "sudo" > /dev/null && echo "User teamlead has sudo access: YES"

echo -e "\n[Directory Permissions (SGID Check)]"
ls -ld /opt/techstart/projects/backend/
ls -ld /opt/techstart/logs/

echo -e "\n[Password Aging (Sample: backend1)]"
chage -l backend1 | grep "Password expires"

echo -e "\n${GREEN}Setup Complete! All tasks for Part 1-6 are implemented.${NC}"
echo -e "${BLUE}==================================================${NC}"
