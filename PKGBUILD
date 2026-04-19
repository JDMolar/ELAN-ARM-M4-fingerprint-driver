# Maintainer: Custom for Elan 0c5e
# Based on: https://aur.archlinux.org/packages/libfprint-2-tod1-elan

pkgname=libfprint-2-tod1-elan-0c5e
pkgver=0.0.1
pkgrel=1
pkgdesc="Proprietary driver for the Elan 04f3:0c5e fingerprint reader (ARM-M4), modified for TUF A15"
arch=('x86_64')
url="https://github.com/TonyHoyle/libfprint-2-tod1-elan"
license=('custom')
depends=('libfprint-tod' 'openssl-1.1')
conflicts=('libfprint-2-tod1-elan')
provides=('libfprint-2-tod1-elan')
source=("elan-driver.tar.gz::https://github.com/TonyHoyle/libfprint-2-tod1-elan/archive/refs/heads/master.tar.gz")
sha256sums=('SKIP')

package() {
    cd "${srcdir}/libfprint-2-tod1-elan-master"
    
    # Install the proprietary driver
    install -Dm644 "usr/lib/x86_64-linux-gnu/libfprint-2/tod-1/libfprint-2-tod1-elan.so" \
        "${pkgdir}/usr/lib/libfprint-2/tod-1/libfprint-2-tod1-elan.so"
    
    # Install udev rules - modified for 0c5e device
    install -Dm644 "lib/udev/rules.d/60-libfprint-2-tod1-elan.rules" \
        "${pkgdir}/usr/lib/udev/rules.d/60-libfprint-2-tod1-elan.rules"
    
    # Update the udev rules to include 0c5e device
    sed -i 's/0c4b/0c5e/g' "${pkgdir}/usr/lib/udev/rules.d/60-libfprint-2-tod1-elan.rules"
    sed -i 's/# //g' "${pkgdir}/usr/lib/udev/rules.d/60-libfprint-2-tod1-elan.rules"
    
    # Add both 0c4b and 0c5e for compatibility
    cat >> "${pkgdir}/usr/lib/udev/rules.d/60-libfprint-2-tod1-elan.rules" << 'EOF'
# Elan Fingerprint Sensor 0c4b (original)
SUBSYSTEM=="usb", ATTRS{idVendor}=="04f3", ATTRS{idProduct}=="0c4b", ATTRS{dev}=="*", TEST=="power/control", ATTR{power/control}="auto", MODE="0660", GROUP="plugdev"
SUBSYSTEM=="usb", ATTRS{idVendor}=="04f3", ATTRS{idProduct}=="0c4b", ENV{LIBFPRINT_DRIVER}="Elan Fingerprint Sensor"

# Elan Fingerprint Sensor 0c5e (HP ProBook 445 G8)
SUBSYSTEM=="usb", ATTRS{idVendor}=="04f3", ATTRS{idProduct}=="0c5e", ATTRS{dev}=="*", TEST=="power/control", ATTR{power/control}="auto", MODE="0660", GROUP="plugdev"
SUBSYSTEM=="usb", ATTRS{idVendor}=="04f3", ATTRS{idProduct}=="0c5e", ENV{LIBFPRINT_DRIVER}="Elan Fingerprint Sensor"
EOF
}
