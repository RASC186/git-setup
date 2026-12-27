#!/usr/bin/env bash

set_git_user() {
	read -p "Name......: " name
	read -p "Email.....: " email	
	git config --global user.name "${name}"
	git config --global user.email "${email}"
}

echo -e "\n\033[32mInstalling Git...\033[0m\n"

sudo apt update
sudo apt upgrade
sudo apt install git

echo -e "\n\033[32mSetting Git Global User...\033[0m\n"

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

echo -e "\n\033[32mCreating the SSH key...\033[0m\n"

ssh-keygen -t ecdsa -b 384 -C "${email}"

if ssh-agent -s | grep -q 'Agent pid *'; then
	ssh-add ~/.ssh/id_ecdsa
else
  echo "\033[31mFailed to start the ssh-agent!\033[0m\n"
  exit
fi

echo -e "\n\033[33mCopy to your Git provider the SSH key bellow:\033[0m\n"
cat ~/.ssh/id_ecdsa.pub
