# 🧠 Disk Usage Alert Script

A simple Bash script to monitor disk usage and send email alerts when usage exceeds a defined threshold.

## 📦 Features
- Checks all mounted partitions
- Sends email alerts to admins
- Logs alerts to `/var/log/disk_alert.log`

## ⚙️ Requirements
- `mailutils` or `ssmtp`
- Bash shell
- Cron (optional for automation)

## 🚀 Usage

1. Set your threshold and admin email in `disk-usage-alert.sh`
2. Make the script executable:
   ```bash
   chmod +x disk-usage-alert.sh

