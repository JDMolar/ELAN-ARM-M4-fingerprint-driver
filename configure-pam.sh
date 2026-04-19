#!/bin/bash
# Script to configure fingerprint authentication for system login
# Run with sudo

if [ "$EUID" -ne 0 ]; then
    echo "Please run with sudo"
    exit 1
fi

echo "Configuring fingerprint authentication for system login..."

# Backup original files
cp /etc/pam.d/system-auth /etc/pam.d/system-auth.backup.$(date +%Y%m%d%H%M%S)
cp /etc/pam.d/login /etc/pam.d/login.backup.$(date +%Y%m%d%H%M%S) 2>/dev/null || true
cp /etc/pam.d/sddm /etc/pam.d/sddm.backup.$(date +%Y%m%d%H%M%S) 2>/dev/null || true
cp /etc/pam.d/greetd /etc/pam.d/greetd.backup.$(date +%Y%m%d%H%M%S) 2>/dev/null || true

echo "Backed up PAM configuration files"

# Configure system-auth to try fingerprint first, then password
# The [success=2 default=ignore] means:
# - If fingerprint succeeds, skip 2 more lines (skip systemd_home check and go to success)
# - If it fails/ignores, continue to next line
sed -i 's/^-auth\s*\[success=2 default=ignore\]/-auth       [success=3 default=ignore]/' /etc/pam.d/system-auth
sed -i '/^-auth\s*\[success=3 default=ignore\]\s*pam_systemd_home.so/a auth       [success=2 default=ignore]  pam_fprintd.so       max_tries=1 timeout=10' /etc/pam.d/system-auth

echo "Configured /etc/pam.d/system-auth"

# Also configure login for TTY
if [ -f /etc/pam.d/login ]; then
    if ! grep -q "pam_fprintd" /etc/pam.d/login; then
        sed -i '/^auth\s*.*\s*pam_unix.so/i auth       sufficient                  pam_fprintd.so       max_tries=1 timeout=10' /etc/pam.d/login
        echo "Configured /etc/pam.d/login"
    fi
fi

# Configure for SDDM (KDE) if present
if [ -f /etc/pam.d/sddm ]; then
    if ! grep -q "pam_fprintd" /etc/pam.d/sddm; then
        sed -i '/^auth\s*.*\s*pam_unix.so/i auth       sufficient                  pam_fprintd.so       max_tries=1 timeout=10' /etc/pam.d/sddm
        echo "Configured /etc/pam.d/sddm"
    fi
fi

# Configure for Greetd (common in Wayland compositors) if present
if [ -f /etc/pam.d/greetd ]; then
    if ! grep -q "pam_fprintd" /etc/pam.d/greetd; then
        sed -i '/^auth\s*.*\s*pam_unix.so/i auth       sufficient                  pam_fprintd.so       max_tries=1 timeout=10' /etc/pam.d/greetd
        echo "Configured /etc/pam.d/greetd"
    fi
fi

# Configure for ly (display manager) if present
if [ -f /etc/pam.d/ly ]; then
    if ! grep -q "pam_fprintd" /etc/pam.d/ly; then
        sed -i '/^auth\s*.*\s*pam_unix.so/i auth       sufficient                  pam_fprintd.so       max_tries=1 timeout=10' /etc/pam.d/ly
        echo "Configured /etc/pam.d/ly"
    fi
fi

echo ""
echo "========================================"
echo "Fingerprint authentication configured!"
echo "========================================"
echo ""
echo "The system will now:"
echo "1. Try fingerprint first"
echo "2. Fall back to password if fingerprint fails/times out"
echo ""
echo "Test by locking your screen or logging out."
echo ""
echo "To revert changes, restore from backup files:"
echo "  /etc/pam.d/system-auth.backup.*"
echo "  /etc/pam.d/login.backup.*"
echo "  etc."
