#!/bin/sh
service sshd stop
service sshd onestop
pkg update -f
pkg install -y noto sudo git cmake pkgconf xorg-minimal twm xterm xclock virtio-gpu-qemu-kmod xf86-video-scfb lightdm lightdm-gtk-greeter xfce xfce4-goodies xfce4-pulseaudio-plugin firefox thunderbird xarchiver networkmgr xdg-user-dirs octopkg
sysrc -f /boot/loader.conf virtio_gpu_qemu_load="YES"
echo 'hw.virtio_gpu_qemu.width="1920"' >> /boot/loader.conf
echo 'hw.virtio_gpu_qemu.height="1080"' >> /boot/loader.conf
echo 'hw.virtio_gpu_qemu.refresh_rate="60"' >> /boot/loader.conf
echo 'kern.suspend_blocked=1' >> /etc/sysctl.conf
echo 'kern.corefile=/dev/null' >> /etc/sysctl.conf
echo 'kern.coredump=0' >> /etc/sysctl.conf
sysrc hostname="freebsd"
sysrc dbus_enable="YES"
sysrc lightdm_enable="YES"
sysrc sshd_enable="NO"
sysrc dumpdev="NO"
pw usermod root -w none
xdg-user-dirs-update
echo 'Section "Device"' > /usr/local/etc/X11/xorg.conf.d/driver-scfb.conf
echo '    Identifier "Card0"' >> /usr/local/etc/X11/xorg.conf.d/driver-scfb.conf
echo '    Driver     "scfb"' >> /usr/local/etc/X11/xorg.conf.d/driver-scfb.conf
echo 'EndSection' >> /usr/local/etc/X11/xorg.conf.d/driver-scfb.conf
echo '%wheel ALL=(ALL:ALL) ALL' >> /usr/local/etc/sudoers
pw useradd -n freebsd -c freebsd -m -w none -G video,wheel -s /bin/sh
xfconf-query -c xfce4-session -np '/shutdown/ShowSuspend' -t 'bool' -s 'false'
xfconf-query -c xfce4-session -np '/shutdown/ShowHibernate' -t 'bool' -s 'false'
xfconf-query -c xfce4-session -np '/shutdown/ShowHybridSleep' -t 'bool' -s 'false'
su -l freebsd -c 'echo ". /usr/local/etc/xdg/xfce4/xinitrc" > ~/.xinitrc'
su -l freebsd -c 'chmod u+x ~/.xinitrc'
su -l freebsd -c 'xdg-user-dirs-update'
rm -f `realpath "${0%/*}/${0##*/}"`
reboot
