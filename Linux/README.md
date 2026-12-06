# Q1 — Linux Commands & System Documentation

Run the commands in Ubuntu/WSL from the repository root.

```bash
lscpu
free -h
lsblk -o NAME,SIZE,TYPE,ROTA,MODEL
uname -a
```

Record your actual results in `system_profile.md`. `ROTA=0` commonly indicates solid-state storage; `ROTA=1` commonly indicates rotational storage. If the device type cannot be determined, write **Not reported** rather than guessing.

Capture command outputs using:

```bash
{
  echo '===== ls -la ~ ====='; ls -la ~
  echo '===== ps aux | head -10 ====='; ps aux | head -10
  echo '===== df -h ====='; df -h
  echo '===== free -h ====='; free -h
} > Linux/commands_output.txt
```
