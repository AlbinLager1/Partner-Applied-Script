#!/bin/bash

echo "=================================="
echo " SYSTEMINFO - LINUX"
echo " Körs av: $USER | Datum: $(date '+%Y-%m-%d %H:%M:%S')"
echo "=================================="
echo ""

#1. ANVÄNDARE
echo "[+] --- Användarinfo ---"
echo "Aktuell användare:"
echo $USER
echo ""
echo "Konto med aktiva shell:"
cat /etc/passwd | grep "sh$"
echo ""
echo "Sudo-rättigheter:"
sudo -l
echo ""

#2. PROGRAM / SYSTEM
echo "[+] --- System & Kernel ---"
uname -a
echo ""
echo "Upptid:"
uptime
echo ""
echo "Sudo-version / kontroll:"
sudo -V 2>dev/null | grep "Sudo ver"
echo ""

#3. HÅRDVARA
echo "[+] --- Hårdvara & Minne ---"
echo "Minnesanvädning (RAM):"
free -h
echo ""
echo "CPU-information:"
lscpu
echo ""
echo "Blockenheter / Hårddiskar:"
lsblk
echo ""

#4.NÄTVERK
echo "[+] --- Nätverkskonfiguration ---"
echo "IP-adresser:"
ip addr
echo ""
echo "Routingtabell:"
ip route
echo ""
