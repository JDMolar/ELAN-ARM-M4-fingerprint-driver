# Elan 0c5e Fingerprint Driver for HP ProBook 445 G8

> **⚠️ Disclaimer**
>
> This repository was created with the assistance of AI (Gemini). The contents are provided as-is for educational and reference purposes.
>
> **Use it as you wish, use it at your own risk.**
>
> While this configuration works on my HP ProBook 445 G8 running Arch Linux (Omarchy), results may vary depending on your specific hardware, software version, and system configuration. Always back up your system before making changes to authentication mechanisms.

This repository contains the configuration files and scripts to set up the Elan ELAN:ARM-M4 (04f3:0c5e) fingerprint sensor on Arch Linux (Omarchy).

## Device Information

- **Sensor**: Elan Microelectronics Corp. ELAN:ARM-M4
- **USB ID**: `04f3:0c5e`
- **Laptop**: HP ProBook 445 G8 Notebook PC
- **OS**: Arch Linux (Omarchy)

## Files

- `PKGBUILD` - Custom Arch package build for the Elan driver
- `configure-pam.sh` - Script to configure fingerprint authentication for system login
- `install.sh` - Installation helper script

## Installation

### 1. Install Dependencies

```bash
yay -S libfprint-elanmoc2-git
sudo pacman -S fprintd
```

### 2. Restart fprintd

```bash
sudo systemctl restart fprintd
```

### 3. Verify Device Detection

```bash
fprintd-list $USER
```

You should see: "found 1 devices" with "ELAN Match-on-Chip 2"

### 4. Enroll Fingerprint

```bash
fprintd-enroll --finger right-index-finger
```

Follow the prompts to scan your finger multiple times.

### 5. Configure System Login

Run the configuration script:

```bash
sudo ./configure-pam.sh
```

This will:
- Modify `/etc/pam.d/system-auth` to try fingerprint first
- Set up fallback to password if fingerprint fails
- Backup your original PAM configuration

### 6. Test

Lock your screen or log out, then try logging in with your fingerprint.

## Troubleshooting

### Device not detected

Check USB device:
```bash
lsusb | grep -i elan
```

Check fprintd logs:
```bash
journalctl -u fprintd --no-pager -n 50
```

### Reset enrollment

Delete all fingerprints:
```bash
fprintd-delete $USER
```

## Tested On

| Laptop Model | OS | Device ID | Status |
|--------------|-----|-----------|--------|
| HP ProBook 445 G8 Notebook PC | Arch Linux (Omarchy) | 04f3:0c5e (ELAN:ARM-M4) | ✅ Working |

> **Note for Omarchy users**: You can also sign in from the lock screen using `omarchy-setup-fingerprint`.

## Notes

- The `libfprint-elanmoc2-git` package includes community patches for Elan MOC2 sensors
- Your device (04f3:0c5e) is supported by the elanmoc2 driver
- The proprietary `libfprint-2-tod1-elan` driver does NOT support 0c5e, use elanmoc2-git instead

## References

- [libfprint](https://fprint.freedesktop.org/)
- [AUR: libfprint-elanmoc2-git](https://aur.archlinux.org/packages/libfprint-elanmoc2-git)
- [Arch Wiki: fprint](https://wiki.archlinux.org/title/Fprint)

## License

This project is released under the [MIT License](LICENSE).

The scripts and configuration files in this repository are provided "as is", without warranty of any kind, express or implied. In no event shall the authors or copyright holders be liable for any claim, damages, or other liability arising from the use of these materials.
