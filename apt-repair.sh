#!/bin/bash
# ================================================
# APT Repair Script for Debian/Ubuntu/Pop!_OS
# Author: AIngram702
# ================================================

# Exit immediately on unhandled error
set -e

echo
echo "=============================================="
echo "  Starting APT Repair Process"
echo "=============================================="
echo

# Step 1 - Clean package cache
echo "[1/6] Cleaning APT cache..."
sudo apt clean

# Step 2 - Update package index
echo "[2/6] Updating package lists..."
sudo apt update -y

# Step 3 - Check for misconfigured or unpacked packages
echo "[3/6] Checking for misconfigured packages..."
if sudo dpkg --audit | grep -q "packages have been unpacked"; then
    echo "→ Misconfigured packages found! Running dpkg --configure -a..."
    sudo dpkg --configure -a
else
    echo "→ No misconfigured packages found."
fi

# Step 4 - Check for broken dependencies
echo "[4/6] Checking for broken dependencies..."
if sudo apt -f install --dry-run | grep -q "broken packages"; then
    echo "→ Broken dependencies detected! Running apt install -f..."
    sudo apt install -f -y
else
    echo "→ No broken dependencies found."
fi

# Step 5 - Perform full system upgrade
echo "[5/6] Performing full system upgrade..."
sudo apt full-upgrade -y

# Step 6 - Remove unused/orphaned packages
echo "[6/6] Removing unused packages..."
sudo apt autoremove --purge -y

echo
echo "=============================================="
echo "  APT Repair Completed Successfully!"
echo "=============================================="
