# install dependencies used for the scripts
sudo pacman -Syu --needed git

# create useful folders for scripts
mkdir -p $HOME/Code/bash
mkdir -p $HOME/Code/rust
if [ ! -d "$HOME/Code/bash/Linux_scripts" ]; then
	git clone https://github.com/HaruNashii/Linux_scripts $HOME/Code/bash/Linux_scripts
fi

# install aur helper (YAY)
if ! command -v yay >/dev/null 2>&1; then
	sudo pacman -Syu --noconfirm --needed base-devel
	git clone https://aur.archlinux.org/yay-bin.git
	cd yay-bin
	makepkg -si
	cd ..
	rm -rf yay-bin
fi

# install useful commands and utilities
yay -Syu --noconfirm --needed topgrade-bin wl-clipboard

# install apps
sudo pacman -Syu --noconfirm --needed gnome-console nautilus discord spotify-launcher
clear
echo "Make sure to select the correct driver for your GPU"
sudo pacman -Syu --needed steam

# install gaming utilities
# sudo pacman -Syu --noconfirm --needed gamemode mangohud gamescope goverlay lact
yay -Syu --confirm --needed protonplus

# install aur apps
yay -Syu --noconfirm --needed zen-browser-bin

# install audio system
sudo pacman -Syu --noconfirm --needed pipewire pipewire-alsa pipewire-pulse wireplumber
systemctl --user enable pipewire pipewire-pulse wireplumber

# install shell utilities
sudo pacman -Syu --noconfirm --needed zsh fastfetch
if ! command -v omz >/dev/null 2>&1; then
	if [ ! -d "$HOME/.oh-my-zsh" ]; then
		sh -c "$(curl -fsSl https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"
	fi
fi
if [ ! -d "$HOME/.oh-my-zsh/custom/plugins/zsh-autosuggestions" ]; then 
	git clone https://github.com/zsh-users/zsh-autosuggestions ~/.oh-my-zsh/custom/plugins/zsh-autosuggestions
fi

# remove dependencies used for the scripts
sudo pacman -R git

# install and configure development packages
# sudo pacman -Syu --noconfirm --needed git rustup base-devel pkgconf fontconfig
# rustup default stable
# yay -Syu --noconfirm --needed git-credential-manager-bin
# git config --global credential.credentialStore plaintext
# git config --global init.defaultBranch main
# git config --global user.email "parajogapaladins@gmail.com"
# git config --global user.name "Elizabeth Stilla Veiga"

# DE and WM overall packages
sudo pacman -Syu --noconfirm --needed xdg-desktop-portal xdg-utils

# install gnome
sudo pacman -Syu --noconfirm --needed gnome-shell gnome-session mutter gnome-control-center gnome-keyring xdg-desktop-portal-gnome extension-manager

# configure gnome
$HOME/Code/bash/Linux_scripts/config_gnome.sh

# install login manager (GDM)
sudo pacman -Syu --noconfirm --needed gdm
sudo systemctl enable gdm

# run overall updates
topgrade -y

sleep 4

# run useless packages and cache cleanup
$HOME/Code/bash/Linux_scripts/rm_unused_pkgs_and_libs.sh
