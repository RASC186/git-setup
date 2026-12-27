#!/usr/bin/env bash

set_git_user() {
	read -p "Name......: " name
	read -p "Email.....: " email	
	git config --global user.name "${name}"
	git config --global user.email "${email}"
}

echo "Installing Git..."

sudo apt update
sudo apt upgrade
sudo apt install git

echo "Setting Git Global User..."

name=$(git config --global user.name)
email=$(git config --global user.name)

if [[ -z "${name}" || -z "${email}" ]]; then
	set_git_user
else
  while true; do
    echo -n "The global user is already defined. Do you want to change it? (y/n): "
    read -r response
    case "$response" in
      [Yy]* )
        set_git_user
        break
        ;;
      [Nn]* )
        break
        ;;
      * )
        echo "Invalid input. Please enter y or n."
        ;;
	  esac
  done
fi

echo "Creating the SSH key..."

ssh-keygen -t ecdsa -b 384 -C "${email}"

if ssh-agent -s | grep -q 'Agent pid *'; then
	ssh-add ~/.ssh/id_ecdsa
else
  echo "Failed to start the ssh-agent!"
  exit
fi

echo "Copy the SSH public key bellow an add it to your Git provider."
cat ~/.ssh/id_ecdsa.pub
