#!/bin/bash

# =========================================
# Debian VM Auto Setup Script
# =========================================

echo "Starting VM setup..."

# Update system
sudo apt update && sudo apt upgrade -y

# Install required packages
sudo apt install -y \
    git \
    curl \
    wget \
    gpg \
    apt-transport-https

echo "Installed basic packages."

# =========================================
# Install Sublime Text
# =========================================

echo "Installing Sublime Text..."

wget -qO - https://download.sublimetext.com/sublimehq-pub.gpg | \
gpg --dearmor | \
sudo tee /usr/share/keyrings/sublimehq-archive.gpg > /dev/null

echo "deb [signed-by=/usr/share/keyrings/sublimehq-archive.gpg] https://download.sublimetext.com/ apt/stable/" | \
sudo tee /etc/apt/sources.list.d/sublime-text.list

sudo apt update
sudo apt install -y sublime-text

echo "Sublime Text installed."

# =========================================
# Add User To sudo Group
# =========================================

echo "Adding current user to sudo group..."

sudo usermod -aG sudo $USER

echo "You may need to log out and back in."

# =========================================
# Install gcmt Script
# =========================================

echo "Installing gcmt..."

sudo cp gcmt /usr/local/bin/gcmt
sudo chmod +x /usr/local/bin/gcmt

echo "gcmt installed."

# =========================================
# Configure Git
# =========================================

echo "Setting up Git..."

read -p "GitHub username: " gitname
read -p "GitHub email: " gitemail

git config --global user.name "$gitname"
git config --global user.email "$gitemail"

echo "Git configured."

# =========================================
# Change Wallpaper
# =========================================

echo "Changing wallpaper..."

WALLPAPER_PATH="$(pwd)/wallpaper.jpg"

gsettings set org.gnome.desktop.background picture-uri "file://$WALLPAPER_PATH"

echo "Wallpaper changed."

# =========================================
# Finished
# =========================================

echo "Setup complete."
echo "Reboot recommended."