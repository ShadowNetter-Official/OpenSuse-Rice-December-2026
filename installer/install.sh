#!/bin/bash

echo "--- Starting ---"

echo "- installing packages with zypper"
sudo zypper refresh
sudo zypper update
sudo tee -a /etc/zypp/repos.d/vscodium.repo << 'EOF'
[gitlab.com_paulcarroty_vscodium_repo]
name=gitlab.com_paulcarroty_vscodium_repo
baseurl=https://paulcarroty.gitlab.io/vscodium-deb-rpm-repo/rpms/
enabled=1
gpgcheck=1
repo_gpgcheck=1
gpgkey=https://gitlab.com/paulcarroty/vscodium-deb-rpm-repo/raw/master/pub.gpg
metadata_expire=1h
EOF
sudo zypper refresh
xargs -a zypper_packages -d '\n' sudo zypper install -y
echo "done"

echo

echo "- installing .bashrc .bash_logout and .profile"
cp ../.bash* $HOME/
cp ../.profile $HOME/
echo "done"

echo

echo "- copying bin folder"
cp ../bin -r $HOME/bin
chmod +x $HOME/bin/*
echo "done"

echo

echo "- setting up configs"
cp -r ../dunst ../kitty ../matuwall ../mpd ../niri ../theme_changer ../waybar ../helix $HOME/.config/

echo "nemo"
xdg-mime default nemo.desktop inode/directory

echo "mpd"
mkdir $HOME/.mpd
mkdir $HOME/Music
systemctl enable --user mpd.service

echo "theme changer"
chmod +x $HOME/.config/theme_changer/*.sh

echo "ly"
sudo cp ../ly/config.lua /etc/ly/config.lua

echo "grub"
sudo cp -r ../grub/sayori_grub_theme /boot/grub2/themes/sayori_grub_theme
sudo cp ../grub/config /etc/default/grub
sudo update-grub

echo "dns"
sudo cp ../dns/resolv.conf /etc/resolv.conf
echo "done"

echo

echo "- installing fonts"
font-manager -i ../fonts/*
echo "done"

echo "- copying wallpapers"
cp -r ../wallpapers $HOME/wallpapers
echo "done"

echo

echo "- installing matuwall"
git clone https://github.com/naurissteins/Matuwall
cd Matuwall
meson setup build --buildtype=release
ninja -C build
sudo ninja -C build install
cd ..
sudo rm -rf Matuwall
echo "done"

echo

echo "- installing ly"
git clone https://github.com/fairyglade/ly
cd ly
sudo zig build installexe -Dinit_system=systemd
sudo systemctl enable ly@tty2.service
sudo systemctl disable getty@tty2.service
cd ..
sudo rm -rf ly
echo "done"

echo "- installing batsignal"
git clone https://github.com/ShadowNetter-Official/batsignal
cd batsignal
sudo make install
cd ..
sudo rm -rf batsignal
echo "done"

echo

echo "- setting up hostname"
sudo hostnamectl set-hostname linux
echo "127.0.1.1 linux" | sudo tee -a /etc/hosts
echo "done"

echo "- installing j4-dmenu-desktop"
git clone https://github.com/enkore/j4-dmenu-desktop
cd j4-dmenu-desktop
./meson-setup.sh build
cd build
meson compile
sudo meson install
cd ..
sudo rm -rf j4-dmenu-desktop
echo "done"

echo

echo "- installing dmenu-wayland"
git clone https://github.com/nyyManni/dmenu-wayland
cd dmenu-wayland
mkdir build
meson build
ninja -C build
sudo ninja -C build install
cd ..
sudo rm -rf dmenu-wayland
echo "done"

echo

echo "- installing cursor"
sudo cp -r ../cursor/Colloid-dark-cursors /usr/share/icons/Colloid-dark-cursors
echo "done"

echo

echo "- installing plymouth theme"
sudo cp -r ../plymouth/evangelion-ui /usr/share/plymouth/themes/evangelion-ui
sudo plymouth-set-default-theme -R evangelion-ui
sudo echo "ShowDelay=0" >> /etc/plymouth/plymouthd.conf
echo "done"

echo

echo "things you should adjust:"
echo
echo "battery: batsignal, niri, waybar, ly"
echo "font size: kitty, dunst, dmenu, waybar"
echo "network interface: waybar"
echo "monitor: niri"
echo "width/height: waybar, matuwall, dunst"
echo "volume and brightness keys: niri"

echo

echo "then you can reboot!!"

echo

echo "--- Finished ---"
