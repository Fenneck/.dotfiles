#!/usr/bin/env  zsh
# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[0;33m'
NC='\033[0m' # No Color

echo -e "${GREEN}┌──────────────────────────────────────┐"
echo -e "${GREEN}│                                      │"
echo -e "${GREEN}│  This repo was heavily referenced    │"
echo -e "${GREEN}│                                      │"
echo -e "${GREEN}│  BY https://github.com/Frost-Phoenix │"
echo -e "${GREEN}│                                      │"
echo -e "${GREEN}│     https://github.com/Sly-Harvey    │"
echo -e "${GREEN}│                                      │"
echo -e "${GREEN}│     https://github.com/yutkat        │"
echo -e "${GREEN}│                                      │"
echo -e "${GREEN}└──────────────────────────────────────┘"

if [[ "$(grep -i nixos </etc/os-release)" ]]; then
	echo "This installation script only works on NixOS! Download an iso at https://nixos.org/download/"
	echo "You can either use this script in the live environment or booted into a system."
	exit 1
fi
\
