#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_DIR="$(dirname "$SCRIPT_DIR")"
BACKUP_DIR="/var/backups/hardening-lab/$(date +%Y%m%d_%H%M%S)"

if [[ "${EUID}" -ne 0 ]]; then
  echo "Iltimos, skriptni sudo bilan ishga tushiring: sudo ./scripts/harden_ubuntu.sh"
  exit 1
fi

echo "[1/4] Zaxira nusxa olinmoqda: $BACKUP_DIR"
mkdir -p "$BACKUP_DIR"
cp -a /etc/ssh/sshd_config "$BACKUP_DIR/sshd_config.bak" 2>/dev/null || true
cp -a /etc/ssh/sshd_config.d "$BACKUP_DIR/sshd_config.d.bak" 2>/dev/null || true
cp -a /etc/sysctl.d "$BACKUP_DIR/sysctl.d.bak" 2>/dev/null || true

echo "[2/4] SSH hardening konfiguratsiyasi qo'llanilmoqda..."
install -m 0644 "$REPO_DIR/configs/99-hardening.conf" /etc/ssh/sshd_config.d/99-hardening.conf
sshd -t
systemctl daemon-reload
systemctl restart ssh.socket 2>/dev/null || true
systemctl restart ssh

echo "[3/4] Sysctl yadro parametrlari qo'llanilmoqda..."
install -m 0644 "$REPO_DIR/configs/99-security.conf" /etc/sysctl.d/99-security.conf
sysctl --system >/dev/null

echo "[4/4] SUID fayllar hisoboti va /tmp holati tekshirilmoqda..."
find / -perm -4000 -type f 2>/dev/null | sort > /tmp/suid_binaries_audit.txt
ls -ld /tmp /var/tmp

echo "Tayyor! SUID ro'yxati /tmp/suid_binaries_audit.txt ga saqlandi."
