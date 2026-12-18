#!/bin/bash

#Enkelt script för MD5-hashcracking med hashcat

HASH_FILE="${1:-my_passwords.txt}"
MASK="${2:-?d?d?d?d?d?d?d?d?d?d?d}"
HASH_TYPE="0"
ATTACK_MODE="3"

if ! command -v hashcat &> /dev/null; then
	echo "ERROR: hashcat är inte installerat!"
	exit 1

fi 

echo "=== Startar Haschcat ==="
hashcat --version | head -n 1

hashcat -m "$HASH_TYPE" -a "$ATTACK_MODE" "$HASH_FILE" "$MASK" -o -w 3 --force

echo " [!] Knäckta lösenord (--show):"
echo "=================="
hashcat -m "$HASH_TYPE" "$HASH_FILE" --show --force
echo "=================="
echo "[*] Hashcat körning slutförd! Allt OK!"
