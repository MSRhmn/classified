# Linux Command Reference

These are reference examples, not a script to run as a whole. Replace placeholders and run commands individually.

A shell is a command interpreter that provides an interface to the operating system.

## System information

```bash
lsb_release -a # shows information about your distribution.
uname -r # to check the kernel info.
whoami # checking the user.
hostname # checking the host you are logged in.
who # check users who are currently logged in.
lastlog -u username # to check last login for security purpose.
uptime # checking the systems uptime.
date # Checking the date on the system.
df -h # Show filesystem disk usage with human-readable sizes.
```

## Tree Navigation

```bash
. # means current directory.
.. # means parent directory.
../.. # backwarding directories.
* #to mark all the files or directories.
pwd # Prints current working directory
cd # Change to the current user's home directory.
cd <path> # Change to the specified directory.
ls -lahit # "-i" stands for inode, which is metadata about the data. "t" option sorts the result by file modification time. "h" ddisplays file sizes in human readable format rather than in bytes.
pushd <dir_name> # Change directory and save the previous directory on the stack.
popd # Return to the directory at the top of the directory stack.
Ctrl - Alt - F1 | F6 # Checking virtual terminals or virtual consoles.
Alt - F7 # Return to graphical desktop env.
```

## File/Directory Manipulation

```bash
touch <file_name> # Create an empty file or update its timestamps.
touch file-{1..20}.txt # Create twenty numbered files in Bash.
printf '%s\n' 'text' > new_file.txt # Write text to a file, replacing its contents; use >> to append.
mv <source> <destination> # Move or rename a file or directory.
cp <source> <destination> # Copy a file.
cp -r <source_directory> <destination_directory> # Copy a directory and its contents.
rm <file_name> # Remove a file. Check the path before running.
rm -r <directory> # Remove a directory and its contents recursively. Destructive: check the path first.
mkdir <directory_name> # Create a directory.
mkdir -p <parent>/<child> # Create nested directories, including missing parents.
rmdir <empty_directory> # Remove an empty directory.
ln <existing_file> <new_link> # Create a hard link to the same file data; hard links cannot cross filesystems.
ln -s <target_path> <new_link> # Create a symbolic link; relative targets are resolved from the link's directory.
```

## Reading/Editing Files

```bash
cat > new_file.txt # Create or replace a file from typed input; press Ctrl+D to finish.
cat <file1> <file2> | less # Read multiple files with paging.
less <file_name> # Read a file with paging.
tail -f <file_name> # Follow new lines appended to a file.
```

### Finding files

```bash
find . # Find files and directories under the current directory.
find . -type f -name '*.log' # Find files whose names match a case-sensitive pattern.
find . -type d -iname 'cache' # Find directories by name, ignoring case.
find . -type f -mmin +1 -mmin -5 # Find files modified between one and five minutes ago.
find . -type f -mtime -7 # Find files modified within the last seven 24-hour periods.
find . -type f -size +5M # Find files larger than 5 MiB (GNU find).
find . -empty # Find empty files and directories.
```

```bash
crontab -l # checking users cronjobs
crontab -e # editing users cronjobs
```

## Users and Groups

```bash
sudo # super users do, sudoers permission.
sudo -i # Start a root login shell.
sudo useradd -m <user_name> # Add a user and create their home directory.
sudo passwd <user_name> # Set or change a user's password.
sudo usermod -s /bin/bash <user_name> # Set a user's login shell.
su - <user_name> # Switch users and load that user's login environment.
sudo passwd <user_name> # Change another user's password as an administrator.
passwd # Change the current user's password.
sudo passwd -l <user_name> # Lock a user's password.
sudo passwd -u <user_name> # Unlock a user's password.
sudo userdel <user_name> # Delete a user account; this does not remove their home directory by default.
sudo groupadd <group_name> # Create a group.
sudo groupdel <group_name> # Delete a group.
sudo usermod -aG <group_name> <user_name> # Add a user to a supplementary group while preserving existing group memberships.
```

### Checking the system users groups and credentials status

```bash
  sudo visudo -c # Validate sudoers syntax.
  sudo visudo # Edit sudoers with syntax validation before saving.
  getent passwd <user_name> # Look up a user account.
  getent group <group_name> # Look up a group.
```

## Permissions

```bash
sudo chown <user_name>:<group_name> <path> # Change file ownership.
chmod 644 <file_name> # Example: owner can read/write; group and others can read.
user, group, everybody
rwx, rwx, rwx
421, 421, 421
7, 7, 7
```

## Miscellaneous

```bash
clear
reset
exit
poweroff
reboot
man
history
history -c # Clear the current shell's in-memory history list.
history | less
ctrl + r  # to serach recent commands.
```

## Debian Package Manager

```bash
sudo apt search <package_name> # Search configured APT repositories for a package.
```
