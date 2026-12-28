set -e
# kernel aur initramfs
cp "$(ls /usr/lib/modules/*/vmlinuz | head -n 1)" /boot/vmlinuz-linux
rm -f /etc/mkinitcpio.conf.d/archiso.conf
mkdir -p /etc/mkinitcpio.d
cat > /etc/mkinitcpio.d/linux.preset <<P
ALL_kver="/boot/vmlinuz-linux"
PRESETS=('default')
default_image="/boot/initramfs-linux.img"
P
sed -i '/^HOOKS=/ s/\(udev\|systemd\)/\1 plymouth/' /etc/mkinitcpio.conf
mkinitcpio -P
# live wali cheezein hatao
userdel -r liveuser 2>/dev/null || true
rm -rf /etc/sysusers.d/liveuser.conf /etc/tmpfiles.d/liveuser.conf /etc/tmpfiles.d/oneos-splash.conf \
  /etc/sudoers.d/liveuser /etc/sddm.conf.d/autologin.conf /etc/systemd/system/getty@tty1.service.d \
  /etc/systemd/journald.conf.d/volatile-storage.conf /etc/systemd/logind.conf.d/do-not-suspend.conf \
  /etc/systemd/system/etc-pacman.d-gnupg.mount /etc/systemd/system/pacman-init.service \
  /etc/systemd/system/choose-mirror.service /etc/systemd/system/livecd-* \
  /etc/ssh/sshd_config.d/10-archiso.conf /etc/xdg/kscreenlockerrc /etc/motd \
  /root/.automated_script.sh /root/.zlogin
find /etc/systemd/system -xtype l -delete
passwd -l root
mkdir -p /etc/skel/.config
cp /etc/xdg/ksplashrc /etc/skel/.config/ksplashrc
pacman-key --init
pacman-key --populate archlinux
pacman -Rns --noconfirm calamares || true
rm -rf /etc/calamares /usr/share/applications/oneos-install.desktop
# bootloader
sed -i 's/^GRUB_DISTRIBUTOR=.*/GRUB_DISTRIBUTOR="OneOS"/' /etc/default/grub
sed -i '/^GRUB_CMDLINE_LINUX_DEFAULT=/ s/"$/ splash"/' /etc/default/grub # quiet splash
grub-install --target=x86_64-efi --efi-directory=/boot/efi --bootloader-id=OneOS
grub-mkconfig -o /boot/grub/grub.cfg
