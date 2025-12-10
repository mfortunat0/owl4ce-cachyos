#!/usr/bin/bash

sudo pacman -Syu 
sudo pacman -S xorg-server xorg-xrandr xorg-xrdb psmisc dunst git \
    openbox rofi rxvt-unicode-truecolor-wide-glyphs tint2 picom \
    obmenu-generator perl-gtk3 pulseaudio pulseaudio-alsa mpd mpc ncmpcpp \
    alsa-utils brightnessctl imagemagick scrot w3m wireless_tools xclip xsettingsd xss-lock \
    thunar thunar-archive-plugin thunar-volman ffmpegthumbnailer tumbler \
    geany geany-plugins gimp gsimplecal inkscape mpv parcellite pavucontrol viewnior xfce4-power-manager \
    htop nano cantarell-fonts

# INSTALLATION - Fonts
mkdir -pv ~/.fonts/{Cantarell,Comfortaa,IcoMoon-Custom,Nerd-Patched,Unifont}
wget --no-hsts -cNP ~/.fonts/Comfortaa/ https://raw.githubusercontent.com/googlefonts/comfortaa/main/fonts/OTF/Comfortaa-{Bold,Regular}.otf
wget --no-hsts -cNP ~/.fonts/IcoMoon-Custom/ https://github.com/owl4ce/dotfiles/releases/download/ng/{Feather,Material}.ttf
wget --no-hsts -cNP ~/.fonts/Nerd-Patched/ https://github.com/owl4ce/dotfiles/releases/download/ng/M+.1mn.Nerd.Font.Complete.ttf
wget --no-hsts -cNP ~/.fonts/Nerd-Patched/ https://github.com/owl4ce/dotfiles/releases/download/ng/{M+.1mn,Iosevka}.Nerd.Font.Complete.Mono.ttf
wget --no-hsts -cNP ~/.fonts/Unifont/ https://unifoundry.com/pub/unifont/unifont-14.0.02/font-builds/unifont-14.0.02.ttf

# INSTALLATION - Icons
mkdir -pv ~/.icons
wget --no-hsts -cN https://github.com/owl4ce/dotfiles/releases/download/ng/{Gladient_JfD,Papirus{,-Dark}-Custom}.tar.xz
tar -xf Gladient_JfD.tar.xz -C ~/.icons/
tar -xf Papirus-Custom.tar.xz -C ~/.icons/
tar -xf Papirus-Dark-Custom.tar.xz -C ~/.icons/
sudo ln -vs ~/.icons/Papirus-Custom /usr/share/icons/
sudo ln -vs ~/.icons/Papirus-Dark-Custom /usr/share/icons/

# INSTALLATION - Wallpaper
mkdir -pv ~/.wallpapers/{mechanical,eyecandy}
wget --no-hsts -cNP ~/.wallpapers/mechanical/ https://github.com/owl4ce/dotfiles/releases/download/ng/{batik-1_4K,okita-souji_FHD}.jpg
wget --no-hsts -cNP ~/.wallpapers/eyecandy/ https://github.com/owl4ce/dotfiles/releases/download/ng/{cherry-blossoms,floral-artistic-2}_FHD.jpg

# INSTALLATION - Extensions
mkdir -pv ~/.urxvt/ext
if [ -e "$HOME/.urxvt/ext/" ]; then
    cd ~/.urxvt/ext/ || exit
fi

curl -LO https://raw.githubusercontent.com/simmel/urxvt-resize-font/master/resize-font

if [ -e "$HOME/.urxvt/ext/" ]; then
    cd ~/.urxvt/ext/ || exit
fi
curl -LO https://raw.githubusercontent.com/mina86/urxvt-tabbedex/master/tabbedex

# INSTALLATION - Dotfiles
if [ ! -e  "$HOME/Documents/" ]; then
    mkdir ~/Documents/
fi

cd ~/Documents/ || exit

git clone --depth 1 --recurse-submodules https://github.com/owl4ce/dotfiles.git

cd ~/Documents/dotfiles || exit

rm -rf .git* 
rm LICENSE
rm *.md
rm EXTRA_JOYFUL/neofetch 

mv EXTRA_JOYFUL/.config/* .config/
mv EXTRA_JOYFUL/.local/* .local/
mv EXTRA_JOYFUL/.* ./

rsync -avxHAXP . ~/

echo feh --bg-fill ~/.wallpapers/mechanical/okita-souji_FHD.jpg >> ~/.config/openbox/autostart.sh

reboot
