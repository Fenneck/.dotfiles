#!/usr/bin/env  bash
# Colors for output
GREEN='\033[0;32m'
C_RESET= GREEN=
echo -e "${GREEN}┌──────────────────────────────────────┐"
echo -e "${GREEN}│                                      │ "
echo -e "${GREEN}│  This repo was heavily referenced    │ "
echo -e "${GREEN}│                                      │ "
echo -e "${GREEN}│  BY https://github.com/Frost-Phoenix │ "
echo -e "${GREEN}│                                      │ "
echo -e "${GREEN}│     https://github.com/Sly-Harvey    │ "
echo -e "${GREEN}│                                      │ "
echo -e "${GREEN}│     https://github.com/yutkat        │ "
echo -e "${GREEN}│                                      │ "
echo -e "${GREEN}│     https://github.com/JaKooLit      │ "
echo -e "${GREEN}│                                      │ "
echo -e "${GREEN}│    https://github.com/Redm00use/     │ "
echo -e "${GREEN}└──────────────────────────────────────┘ ${C_RESET}"

# if [[ "$(grep -i nixos </etc/os-release)" ]]; then
#	echo "This installation script only works on NixOS! Download an iso at https://nixos.org/download/"
#	echo "You can either use this script in the live environment or booted into a system."
#	exit 1
# fi

# If  the user is in the file /home/${username}/.dotfiles
# cd ../../../etc/nixos/configuration

# gets the script's source file pathname, strips it to just the path portion, 
# cds to that path, 
# then uses pwd to return the (effectively) full path of the script. 
# This is assigned to DIR. After all of that, 
# the context is unwound so you end up back in the directory you started at but with an environment variable DIR containing the script's path.
DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"

# "$HOME" can be useful aswell

# Colors (TTY only)   
if [[ -t 1 ]]; then
  C_RESET=$'\033[0m'
  C_RED=$'\033[0;31m'
  C_GRN=$'\033[0;32m'
  C_YEL=$'\033[1;33m'
  C_BLU=$'\033[0;34m'
  C_MAG=$'\033[0;35m'
  C_CYN=$'\033[0;36m'
  C_WHT=$'\033[1;37m'
else
  C_RESET= C_RED= C_GRN= C_YEL= C_BLU= C_MAG= C_CYN= C_WHT=
fi

###############################################################################
# Flag
###############################################################################
FLAG_FORCE=false
FLAG_QUIET=false
###############################################################################
# Logging Helpers Credits go to Redm00use
###############################################################################
_ts() { date +"%Y-%m-%d %H:%M:%S"; }
_log_raw() { echo -e "[$(_ts)] $*"; }

log()     { $FLAG_QUIET || _log_raw "${C_WHT}[LOG]${C_RESET} $*";  }
info()    { $FLAG_QUIET || _log_raw "${C_BLU}[INFO]${C_RESET} $*"; }
success() { $FLAG_QUIET || _log_raw "${C_GRN}[ OK ]${C_RESET} $*"; }
warn()    { _log_raw "${C_YEL}[WARN]${C_RESET} $*"; }
err()     { _log_raw "${C_RED}[ERR ]${C_RESET} $*"; ERROR_MESSAGES+=("$*"); }
headline(){ $FLAG_QUIET || _log_raw "\n${C_MAG}=== $* ===${C_RESET}\n"; }
die()     { err "$1"; exit "${2:-1}"; }
add_summary(){ SUMMARY_MESSAGES+=("$*"); }

#Check if the user (hopefully) use NixOs
if [[ ! -f /etc/NIXOS ]]; then
      die "This does not appear to be NixOS" 4
    else
    success "Detected NixOS \n"
fi

read -rp "$CAT Enter Your New Hostname: press Enter to use ${C_YEL} [ default ] ${C_RESET}" hostName  </dev/tty 
echo " "

if [ -z "$hostName" ]; then
  hostName="default"
  else 
   success "Host : $hostName \n"
  fi

if [ "$hostName" != "default" ]; then   
    mkdir -p hosts/"$hostName"
    cp hosts/default/*.nix hosts/"$hostName"
  else
  echo "Default was choosen"
  fi


 installusername=$(echo $USER)
sed -i 's/username\s*=\s*"\([^"]*\)"/username = "'"$installusername"'"/' ./flake.nix


info "Generating The Hardware Configuration"
attempts=0
max_attempts=3
hardware_file="./hosts/$hostName/hardware-configuration.nix"

while [ $attempts -lt $max_attempts ]; do
    sudo nixos-generate-config --show-hardware-config >"$hardware_file" 2>/dev/null

    if [ -f "$hardware_file" ]; then
       success "Hardware configuration successfully generated."
        break
    else
        warn "Failed to generate hardware configuration. Attempt $(($attempts + 1)) of $max_attempts."
        attempts=$(($attempts + 1))

        # Exit if this was the last attempt
        if [ $attempts -eq $max_attempts ]; then
            err "Unable to generate hardware configuration after $max_attempts attempts."
            die
        fi
    fi
done
 
 # Update host in flake.nix (first occurrence of host = "...")
sed -i -E '0,/(^\s*host\s*=\s*")([^"]*)(";)/s//\1'"$hostName"'\3/' ./flake.nix


echo "-----"
git config --global user.name "Fenneck"
git config --global user.email "missfenneck@hotmail.com"
git add .

# Verify
echo "$OK Hostname updated in flake.nix:"
grep -E "^[[:space:]]*host[[:space:]]*=" ./flake.nix | head -1 || true

# Set the Nix configuration for experimental features
NIX_CONFIG="experimental-features = nix-command flakes"



#sudo nix flake update
sudo nixos-rebuild switch --flake .#"${hostName}" 


# Prompt user to reboot
    read -rp "${CAT} Would you like to reboot now? (y/n): ${RESET}" HYP

    if [[ "$HYP" =~ ^[Yy]$ ]]; then
        # If user confirms, reboot the system
        systemctl reboot
    else
        # Print a message if the user does not want to reboot
        echo "Reboot skipped."
    fi
else
    # Print error message if Hyprland is not installed
    printf "\n${WARN} Hyprland failed to install. Please check Install-Logs...${RESET}\n\n"
    exit 1
fi