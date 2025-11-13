Task Overview

You have to create a shell script called create_users.sh.

This script will:

Read a text file employees.txt.

Each line has a username and group names.

For each user:

Create the user if it doesn’t exist.

Add the user to the groups.

Create a home folder.

Generate a random password.

Save the password to /var/secure/user_passwords.txt.

Log all actions to /var/log/user_management.log.

Example Input (employees.txt)
light; sudo,dev,www-data
siyoni; sudo
manoj; dev,www-data

Steps the Script Performs

Check if running as root.

Check if the input file exists.

Create /var/secure and /var/log if missing, set permissions.

Read each line from the file.

Create groups if they don’t exist.

Create user if missing.

Add user to groups.

Generate a 12-character random password and set it.

Save username and password to /var/secure/user_passwords.txt.

Log actions to /var/log/user_management.log.

Commands to Run
chmod +x create_users.sh
sudo ./create_users.sh employees.txt
sudo cat /var/secure/user_passwords.txt
sudo cat /var/log/user_management.log

Example Output

Passwords file

light:aB7xK9dPzLwR
siyoni:Jk3rP2sLwMnV
manoj:Qx9aTf8nZyUs


Log file

[2025-11-13 16:40:20] [INFO] Created user light and added to groups: sudo,dev,www-data
[2025-11-13 16:40:22] [INFO] Created user siyoni and added to group: sudo
[2025-11-13 16:40:24] [INFO] Created user manoj and added to groups: dev,www-data