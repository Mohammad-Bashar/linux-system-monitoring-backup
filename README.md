
# Linux System Monitoring and Automated Backup

A beginner-friendly Linux administration project built using Bash scripting, Linux command-line tools, and cron scheduling.

This project demonstrates how to monitor system health, create compressed backups, test file restoration, and automate tasks on Linux.

## Project Features

- Monitor system date and time.
- Display hostname and system uptime.
- Check disk usage and generate warnings.
- Monitor memory usage.
- Generate timestamped health reports.
- Create compressed backups using tar and gzip.
- Test backup restoration.
- Schedule automatic backups using cron.
- Record scheduled task output in log files.

## Project Structure

```text
cloud-projects/
├── README.md
├── .gitignore
├── system-health-checker/
│   └── system-check.sh
└── backup-system/
    └── backup.sh
```

Generated reports, backup archives, restore-test files, and log files are excluded from GitHub using `.gitignore`.

## Requirements

- Ubuntu or another Linux distribution
- Bash shell
- tar and gzip
- awk and standard Linux utilities
- cron for scheduled tasks
- Git for version control

Install the required packages on Ubuntu:

```bash
sudo apt update
sudo apt install git cron
```

Check the cron service:

```bash
sudo service cron status
```

If cron is installed but not running:

```bash
sudo service cron start
```

## 1. Linux System Health Checker

**File:** `system-health-checker/system-check.sh`

This script collects important system information and saves the results in a timestamped report.

### Information collected

- Current date and time
- Hostname
- System uptime
- Root filesystem disk usage
- Memory usage
- Warning messages when usage reaches 80%

### Run the script

```bash
bash ~/cloud-projects/system-health-checker/system-check.sh
```

Reports are saved in:

```text
~/cloud-projects/system-health-checker/reports/
```

### How it works

- `date` displays the current date and time.
- `hostname` displays the system hostname.
- `uptime` shows how long the system has been running.
- `df -h /` displays disk usage in a human-readable format.
- `free -h` displays memory information.
- `awk` extracts and processes specific values.
- `if/else` checks whether usage has reached the warning threshold.
- `tee` displays output in the terminal while saving it to a report file.

The memory percentage calculation is a basic learning example. For more accurate Linux memory-pressure monitoring, the script can be improved to use the available-memory value.

## 2. Automated Backup System

**File:** `backup-system/backup.sh`

The backup script creates a compressed archive of the System Health Checker project.

### Backup process

1. Checks whether the source folder exists.
2. Creates the backup directory if necessary.
3. Generates a timestamp for the backup filename.
4. Creates a compressed `.tar.gz` archive.
5. Displays the backup location and file size.
6. Reports an error if the backup fails.

### Run the backup

```bash
bash ~/cloud-projects/backup-system/backup.sh
```

Backups are saved in:

```text
~/cloud-projects/backup-system/backups/
```

### List backup files

```bash
ls -lh ~/cloud-projects/backup-system/backups/
```

### Inspect an archive

Replace `ARCHIVE_NAME.tar.gz` with the actual filename.

```bash
tar -tzf ~/cloud-projects/backup-system/backups/ARCHIVE_NAME.tar.gz
```

Here, `tar` manages the archive, `-t` lists its contents, `-z` handles gzip compression, and `-f` specifies the archive file.

## 3. Backup Restoration Test

A backup is useful only if its contents can be restored.

The following commands extract the newest backup into a separate test directory without overwriting the original project.

```bash
cd ~/cloud-projects/backup-system

BACKUP_FILE=$(ls -t backups/*.tar.gz | head -n 1)

mkdir -p restore-test

tar -xzf "$BACKUP_FILE" -C restore-test

ls -R restore-test
```

### Command explanation

- `ls -t` lists files with the newest first.
- `head -n 1` selects the first filename.
- `mkdir -p` creates the restore directory if it does not exist.
- `tar -xzf` extracts the compressed archive.
- `-C restore-test` extracts files into the specified directory.
- `ls -R` lists the extracted contents recursively.

Run this test only after a valid backup has been created.

## 4. Automatic Backup Scheduling with Cron

Cron is a Linux service that runs commands at scheduled times. A crontab stores the scheduled jobs for a user.

### Edit the schedule

```bash
crontab -e
```

### Daily backup at 9:00 PM IST

If the Linux system timezone is UTC, use:

```cron
30 15 * * * /bin/bash /home/bashar/cloud-projects/backup-system/backup.sh >> /home/bashar/cloud-projects/backup-system/cron.log 2>&1
```

**Important:** Replace `/home/bashar` with your actual home directory if it differs.

Check your home directory:

```bash
echo "$HOME"
```

### Cron schedule explanation

The five scheduling fields are:

```text
minute hour day-of-month month day-of-week
```

For `30 15 * * *`:

- `30` means minute 30.
- `15` means hour 15, or 3:30 PM UTC.
- The three asterisks mean every day, every month, and every day of the week.

15:30 UTC corresponds to 9:00 PM Indian Standard Time (IST).

Cron uses the system's timezone. Check it using:

```bash
date
timedatectl
```

### Log output

In the scheduled command:

- `>>` appends output to the log file.
- `2>&1` sends error output to the same log file.

Check scheduled jobs:

```bash
crontab -l
```

Check the log:

```bash
cat ~/cloud-projects/backup-system/cron.log
```

**Note:** The computer and cron service must be running at the scheduled time. If using WSL, the WSL environment must also be running.

### Test cron temporarily

For a short test, the following schedule runs the backup every minute:

```cron
* * * * * /bin/bash /home/bashar/cloud-projects/backup-system/backup.sh >> /home/bashar/cloud-projects/backup-system/cron.log 2>&1
```

After confirming that automatic backups work, restore the daily schedule:

```cron
30 15 * * * /bin/bash /home/bashar/cloud-projects/backup-system/backup.sh >> /home/bashar/cloud-projects/backup-system/cron.log 2>&1
```

Avoid leaving the every-minute schedule enabled because it creates many backup archives.

## Linux Commands Practiced

| Command | Purpose |
|---|---|
| `pwd` | Shows the current directory |
| `ls -lh` | Lists files with readable sizes |
| `cd` | Changes directory |
| `mkdir -p` | Creates a directory if needed |
| `date` | Displays date and time |
| `hostname` | Displays the hostname |
| `uptime` | Shows system uptime |
| `df -h /` | Displays root filesystem disk usage |
| `free -h` | Displays memory information |
| `awk` | Processes and extracts text |
| `tar -czf` | Creates a gzip-compressed archive |
| `tar -xzf` | Extracts a gzip-compressed archive |
| `crontab -e` | Edits scheduled jobs |
| `crontab -l` | Lists scheduled jobs |
| `git status` | Shows Git working-tree status |

## Skills Demonstrated

- Linux command-line fundamentals
- Bash scripting
- Variables and conditional statements
- System resource monitoring
- Report generation and logging
- Compressed backups
- Restore testing
- Cron-based task automation
- Git version control

## Future Improvements

- Improve memory monitoring using Linux available-memory information.
- Add backup retention to remove old archives safely.
- Add stronger error handling.
- Send alerts when disk usage exceeds a threshold.
- Automate restore-integrity testing.
- Improve log rotation and reporting.

## License

This project was created for learning and portfolio purposes. Add a license file if you want to specify how others may reuse the code.
