# Q1 — CO1: Linux System Profile and Command Outputs

## Objective
Demonstrate basic Linux terminal commands and document the computer's system configuration.

## Commands to execute

```bash
whoami
pwd
date
hostname
uname -a
cat /etc/os-release
lscpu
free -h
df -h
lsblk
ip addr
ps aux | head
```

| Command | Purpose |
|---|---|
| `whoami` | Shows the current user |
| `pwd` | Shows the current directory |
| `date` | Displays date and time |
| `hostname` | Displays the computer's hostname |
| `uname -a` | Displays kernel and system details |
| `cat /etc/os-release` | Identifies the Linux distribution |
| `lscpu` | Displays processor information |
| `free -h` | Displays RAM usage |
| `df -h` | Displays disk usage |
| `lsblk` | Lists storage devices |
| `ip addr` | Displays network interfaces |
| `ps aux` | Lists running processes |

## Save command output

Run from the repository root:

```bash
{
  echo "===== USER ====="; whoami
  echo "===== DATE ====="; date
  echo "===== HOSTNAME ====="; hostname
  echo "===== KERNEL ====="; uname -a
  echo "===== OS ====="; cat /etc/os-release
  echo "===== CPU ====="; lscpu
  echo "===== MEMORY ====="; free -h
  echo "===== DISK ====="; df -h
  echo "===== STORAGE DEVICES ====="; lsblk
  echo "===== NETWORK ====="; ip addr
} > Linux/linux-command-output.txt 2>&1
```

## System profile

Complete using your actual command output.

| Property | Your system |
|---|---|
| Linux distribution and version | TODO |
| Kernel version | TODO |
| Hostname | TODO |
| CPU model | TODO |
| RAM | TODO |
| Storage | TODO |
| Network interface | TODO |

Add a terminal screenshot to the top-level `Screenshots/` folder. If you use WSL or a virtual machine, mention that in your system profile.
