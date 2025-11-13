#!/bin/bash
# Simple User Management Script
# Usage: sudo ./create_users.sh employees.txt

INPUT_FILE=$1
PASSWORD_FILE="/var/secure/user_passwords.txt"
LOG_FILE="/var/log/user_management.log"

# Make sure folders exist
sudo mkdir -p /var/secure
sudo mkdir -p /var/log
sudo touch $PASSWORD_FILE $LOG_FILE
sudo chmod 600 $PASSWORD_FILE $LOG_FILE

while IFS=';' read -r user groups; do
  # Skip blank lines or comments
  [[ -z "$user" || "$user" =~ ^# ]] && continue

  user=$(echo "$user" | xargs)
  groups=$(echo "$groups" | tr -d '[:space:]')

  # Create groups
  IFS=',' read -r -a groupArr <<< "$groups"
  for g in "${groupArr[@]}"; do
    sudo groupadd -f "$g"
  done

  # Create user
  if id "$user" &>/dev/null; then
    echo "$user already exists"
  else
    sudo useradd -m -s /bin/bash "$user"
    sudo usermod -a -G "$groups" "$user"
    pass=$(openssl rand -base64 12 | cut -c1-12)
    echo "$user:$pass" | sudo chpasswd
    echo "$user:$pass" | sudo tee -a $PASSWORD_FILE >/dev/null
    echo "Created $user"
  fi
done < "$INPUT_FILE"

echo "Done! Passwords saved to $PASSWORD_FILE"
