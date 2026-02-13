#!/bin/bash

ARCH=$(uname -a)
CPU_PHYSICAL=$(lscpu | grep "Socket(s)" | awk '{print $2}')
CPU_VIRTUAL=$(nproc)

RAM_USED=$(free -m | awk '/Mem:/ {print $3}')
RAM_TOTAL=$(free -m | awk '/Mem:/ {print $2}')
RAM_PERCENT=$(free | awk '/Mem:/ {printf("%.2f"), $3/$2*100}')

DISK_USED=$(df -h --total | grep total | awk '{print $3}')
DISK_TOTAL=$(df -h --total | grep total | awk '{print $2}')
DISK_PERCENT=$(df -h --total | grep total | awk '{print $5}')

CPU_LOAD=$(top -bn1 | grep "Cpu(s)" | awk '{print 100 - $8}')
LAST_BOOT=$(who -b | awk '{print $3 " " $4}')
LVM_USE=$(lsblk | grep "lvm" > /dev/null && echo "yes" || echo "no")

TCP_CONN=$(ss -ta | grep ESTAB | wc -l)
USER_LOG=$(who | wc -l)

IP_ADDR=$(hostname -I | awk '{print $1}')
MAC_ADDR=$(ip link | grep ether | awk '{print $2}' | head -n1)

SUDO_CMDS=$(journalctl _COMM=sudo | grep COMMAND | wc -l)

wall "Architecture: $ARCH
CPU physical: $CPU_PHYSICAL
vCPU: $CPU_VIRTUAL
Memory Usage: ${RAM_USED}/${RAM_TOTAL}MB (${RAM_PERCENT}%)
Disk Usage: ${DISK_USED}/${DISK_TOTAL} (${DISK_PERCENT})
CPU load: ${CPU_LOAD}%
Last boot: $LAST_BOOT
LVM use: $LVM_USE
Connections TCP: $TCP_CONN
User log: $USER_LOG
Network: IP $IP_ADDR ($MAC_ADDR)
Sudo: $SUDO_CMDS cmd"
