#!/bin/bash

##############################################
########### FOR DEBIAN DISTRO ################
##############################################

echo "Installing Tmux and Git...."

apt update && apt install tmux git -y

sleep 3

cd /home/admin && git clone https://github.com/bijaypachhai/dotfiles.git && cp /home/admin/dotfiles/ghostty/.tmux.conf /home/admin/.tmux.conf && cp /home/admin/dotfiles/ghostty/ghostty-info /home/admin/ghostty-info && rm -r /home/admin/dotfiles

sleep 2

sudo apt-get update
sudo apt-get install ca-certificates curl
sudo install -m 0755 -d /etc/apt/keyrings
sudo curl -fsSL https://download.docker.com/linux/debian/gpg -o /etc/apt/keyrings/docker.asc
sudo chmod a+r /etc/apt/keyrings/docker.asc

# Add the repository to Apt sources:
echo \
  "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/docker.asc] https://download.docker.com/linux/debian \
  $(. /etc/os-release && echo "$VERSION_CODENAME") stable" | \
  sudo tee /etc/apt/sources.list.d/docker.list > /dev/null
sudo apt-get update

sleep 2
echo "Now Installing Docker"
sudo apt-get install docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin -y

sleep 2
echo "Adding user to docker group"
usermod -aG docker admin

#################################################
############## FOR UBUNTU DISTRO ################
#################################################

echo "Installing Tmux and Git...."

apt update && apt install tmux git -y

sleep 3

cd /home/ubuntu && git clone https://github.com/bijaypachhai/dotfiles.git && cp /home/ubuntu/dotfiles/ghostty/.tmux.conf /home/ubuntu/.tmux.conf && cp /home/ubuntu/dotfiles/ghostty/ghostty-info /home/ubuntu/ghostty-info && rm -r /home/ubuntu/dotfiles

sleep 2

apt-get update
apt-get install ca-certificates curl
install -m 0755 -d /etc/apt/keyrings
curl -fsSL https://download.docker.com/linux/ubuntu/gpg -o /etc/apt/keyrings/docker.asc
chmod a+r /etc/apt/keyrings/docker.asc

# Add the repository to Apt sources:
echo \
  "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/docker.asc] https://download.docker.com/linux/ubuntu \
  $(. /etc/os-release && echo "${UBUNTU_CODENAME:-$VERSION_CODENAME}") stable" | \
  tee /etc/apt/sources.list.d/docker.list > /dev/null
apt-get update

sleep 2
echo "Now Installing Docker"
apt-get install docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin -y

sleep 2
echo "Adding user to docker group"
usermod -aG docker ubuntu