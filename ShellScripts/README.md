# Q2 — Shell Scripting & Automation

From the repository root in Ubuntu/WSL:

```bash
chmod +x ShellScripts/sysinfo.sh ShellScripts/backup.sh
./ShellScripts/sysinfo.sh
./ShellScripts/sysinfo.sh > ShellScripts/sysinfo_output.txt
./ShellScripts/backup.sh ~/DeveloperPortfolio
```

The backup script creates a timestamped `.tar.gz` archive and appends a result line to `~/DeveloperPortfolio_Backups/backup.log`.
