#!/bin/bash
# Elan 0c5e Fingerprint Driver Installation Script
# For HP ProBook 445 G8 and similar laptops with Elan ELAN:ARM-M4 (04f3:0c5e)

echo "=========================================="
echo "Elan 0c5e Fingerprint Driver Installer"
echo "=========================================="
echo ""

# Colors
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

echo -e "${YELLOW}Step 1: Installing dependencies...${NC}"
echo "This will install:"
echo "  - libfprint-tod (replaces libfprint)"
echo "  - openssl-1.1"
echo "  - libfprint-2-tod1-elan (patched for 0c5e)"
echo ""
echo "Run the following commands:"
echo ""
echo "# Install libfprint-tod first (it conflicts with libfprint)"
echo "yay -S libfprint-tod"
echo ""
echo "# Install openssl-1.1 dependency"
echo "yay -S openssl-1.1"
echo ""

echo -e "${YELLOW}Step 2: Building custom driver for 0c5e...${NC}"
echo ""
echo "cd ~/elan-0c5e-driver"
echo "makepkg -si"
echo ""

echo -e "${YELLOW}Step 3: Reload udev rules${NC}"
echo "sudo udevadm control --reload-rules"
echo "sudo udevadm trigger"
echo ""

echo -e "${YELLOW}Step 4: Restart fprintd${NC}"
echo "systemctl --user restart fprintd"
echo ""

echo -e "${YELLOW}Step 5: Verify installation${NC}"
echo "fprintd-list \$USER"
echo ""

echo -e "${YELLOW}Step 6: Enroll fingerprint (if device detected)${NC}"
echo "fprintd-enroll --finger right-index-finger"
echo ""

echo "=========================================="
echo "Alternative: Manual Installation"
echo "=========================================="
echo "If the PKGBUILD doesn't work:"
echo ""
echo "# Option A: Try installing original elan driver"
echo "yay -S libfprint-2-tod1-elan"
echo ""
echo "# Then manually add your device ID to udev rules:"
echo "sudo tee /etc/udev/rules.d/60-libfprint-2-device-elan-0c5e.rules << 'EOF'"
echo '# Elan Fingerprint Sensor 0c5e'
echo 'SUBSYSTEM=="usb", ATTRS{idVendor}=="04f3", ATTRS{idProduct}=="0c5e", MODE="0660", GROUP="plugdev"'
echo 'EOF'
echo ""
echo "sudo udevadm control --reload-rules"
echo "sudo udevadm trigger"
echo ""

echo "=========================================="
echo "Troubleshooting"
echo "=========================================="
echo "1. Check if device is detected:"
echo "   lsusb | grep -i elan"
echo ""
echo "2. Check fprintd logs:"
echo "   journalctl -u fprintd --no-pager -n 50"
echo ""
echo "3. Debug libfprint:"
echo "   LIBFPRINT_DEBUG=1 fprintd-list \$USER"
echo ""
echo "4. Check if driver loads:"
echo "   ls -la /usr/lib/libfprint-2/tod-1/"
echo ""
echo "5. If device still not detected, the proprietary driver"
echo "   may not support 0c5e. Try libfprint-elanmoc2-git from AUR:"
echo "   yay -S libfprint-elanmoc2-git"
echo ""
