*This project has been created as part of the 42 curriculum by osivkov.*

# Born2beroot

Hardened Linux server setup inside a virtual machine, focused on security, access control, and basic monitoring automation.

---

## 📚 Project Overview

Born2beroot consists of building a minimal Linux server (without GUI) and applying strict security rules.

The system was configured manually inside a virtual machine and includes:

- Encrypted LVM partitions
- SSH hardening
- Firewall configuration
- Strict password policies
- Sudo security logging
- Mandatory Access Control (AppArmor)
- Automated monitoring via Bash + cron

The virtual machine image is intentionally not included in this repository.

---

## 🖥 Infrastructure Design

The system was configured using a minimal-attack-surface approach:

- No graphical interface installed
- Only required services enabled
- Root login disabled over SSH
- Non-standard SSH port (4242)
- Encrypted LVM volumes
- Strict firewall rules
- Centralized sudo logging

This simulates a basic production-style hardened Linux environment.
This setup reflects a layered defense strategy commonly used in hardened Linux server environments.


---

## 🗺 Architecture Diagram

```text
	┌───────────────────────────────┐
	│   Virtual Machine (Debian)    │
	│   - no GUI                    │
	│   - hardened configuration    │
	└───────────────┬───────────────┘
					│
			SSH (4242/tcp)
					│
		┌──────────▼───────────┐
		│       sshd           │
		│  - root login: off   │
		│  - port: 4242        │
		└──────────┬───────────┘
					│
		┌──────────▼───────────┐
		│        UFW            │
		│  - default deny       │
		│  - allow 4242/tcp     │
		└──────────┬───────────┘
					│
	┌───────────────▼────────────────────────┐
	│            System Hardening             │
	│  - AppArmor (MAC)                       │
	│  - Password policy (PAM/chage)          │
	│  - sudo logging (/var/log/sudo/)        │
	└───────────────┬────────────────────────┘
					│
		┌──────────▼───────────┐
		│   monitoring.sh      │
		│  - cron: every 10m   │
		│  - wall broadcast    │
		└──────────┬───────────┘
					│
		┌──────────▼───────────┐
		│   Observability       │
		│  - CPU/RAM/DISK       │
		│  - TCP/users/IP/MAC   │
		│  - sudo cmd count     │
		└───────────────────────┘
```

---

## 🔐 Operating System Choice

Debian stable was selected.

### Debian vs Rocky Linux

**Debian**
- Beginner-friendly
- Large community
- APT package manager
- AppArmor integration

**Rocky Linux**
- Enterprise-oriented
- SELinux enforced by default
- DNF/YUM ecosystem

Debian was chosen for simplicity and documentation clarity.

---

## 🛡 Security Layers

Security was implemented in layers:

1. Disk encryption (LUKS + LVM)
2. SSH hardening (port 4242, no root login)
3. Firewall filtering (UFW)
4. Mandatory Access Control (AppArmor)
5. Strong password policy (PAM + chage)
6. Sudo logging and restrictions
7. Monitoring automation

---

## 🔑 Password Policy

Configured using PAM and system tools:

- Minimum length: 10 characters
- Must contain uppercase, lowercase, digit
- Maximum 3 consecutive identical characters
- Password expiration: 30 days
- Minimum 2 days between changes
- 7-day expiration warning
- Password history enforcement
- Root password follows same complexity rules

All existing users updated to comply.

---

## 🧰 Sudo Hardening

Sudo configured with:

- Maximum 3 authentication attempts
- Custom bad password message
- Full input/output logging
- Logs stored in `/var/log/sudo/`
- TTY required
- Restricted secure_path

This improves traceability and limits privilege escalation risks.

---

## 🔥 Firewall Configuration

Using UFW:

- Default deny incoming
- Only port 4242 allowed
- Additional ports opened only for bonus services

Firewall is enabled at boot.

---

## 📊 Monitoring Automation

A Bash script (`monitoring.sh`) runs:

- At system startup
- Every 10 minutes via cron

It broadcasts system metrics via `wall`:

- Architecture & kernel
- CPU (physical & virtual)
- RAM usage
- Disk usage
- CPU load
- Last reboot
- LVM status
- Active TCP connections
- Logged-in users
- IP & MAC address
- Sudo command count

This demonstrates automation and observability fundamentals.

This provides basic infrastructure observability without relying on external monitoring systems.


---

## ⭐ Bonus Implementation

Bonus work includes:

- Extended LVM partition structure
- Deployment of additional services
- Firewall rule adaptation for new services
- Hardened base extended with functional service stack

---

## 📁 Repository Structure

```
README.md
monitoring.sh
configs/
```

The VM image is not included, as required by the project rules.

---

## 🔁 Reproducing the Environment

To replicate:

1. Install Debian stable in VirtualBox
2. Configure encrypted LVM partitions
3. Install minimal system (no GUI)
4. Configure SSH on port 4242 (disable root login)
5. Enable UFW and allow required ports
6. Enable AppArmor
7. Configure password policy via PAM
8. Harden sudo
9. Deploy monitoring.sh and schedule with cron

---

## 🧠 Key Learnings

- Linux system installation & hardening
- LVM and encrypted partitions
- SSH & firewall configuration
- PAM and password enforcement
- Sudo audit logging
- Bash scripting & cron automation
- Security layering mindset
