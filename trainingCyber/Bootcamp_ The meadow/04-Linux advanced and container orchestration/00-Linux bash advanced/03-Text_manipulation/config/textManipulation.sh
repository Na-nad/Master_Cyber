#!/bin/bash

LAB="$HOME/linux-lab"
BIN="$LAB/bin"

RESET="\033[0m"
BOLD="\033[1m"
DIM="\033[2m"
RED="\033[31m"
GREEN="\033[32m"
YELLOW="\033[33m"
BLUE="\033[34m"
CYAN="\033[36m"
GRAY="\033[90m"

info()  { echo -e "${BLUE}[*]${RESET} $1"; }
ok()    { echo -e "${GREEN}[+]${RESET} $1"; }
warn()  { echo -e "${YELLOW}[!]${RESET} $1"; }
err()   { echo -e "${RED}[-]${RESET} $1"; }

title() {
echo -e "\n${BOLD}${CYAN}=== textManipulation Lab ===${RESET}\n"
}

# ----------------------------
# START LAB
# ----------------------------
start_lab() {
title
info "Creating text manipulation lab..."
sleep 1

if [ -d "$LAB" ]; then
warn "Existing lab detected → removing"
rm -rf "$LAB"
fi

mkdir -p "$LAB"
cd "$LAB" || exit

info "Generating files..."

# lorem.txt
cat <<EOF > lorem.txt
Lorem ipsum dolor sit amet
Loxondota appears here
Another line
Nothing here
Loxondota again
EOF

# sample.txt
cat <<EOF > sample.txt
A 10
B 20
A 10
C 30
B 20
D 40
E 10
A 30
EOF

# iris.data
cat <<EOF > iris.data
5.1,3.5,1.4,0.2,setosa
4.9,3.0,1.4,0.2,setosa
6.2,3.4,5.4,2.3,virginica
5.9,3.0,5.1,1.8,virginica
6.0,2.2,4.0,1.0,versicolor
5.5,2.3,4.0,1.3,versicolor
EOF

ok "Lab ready"
echo
echo -e "${CYAN}Location:${RESET} cd ~/linux-lab"
echo
}

# ----------------------------
# RESET
# ----------------------------
reset_lab() {
title
info "Removing lab..."
sleep 1

if [ -d "$LAB" ]; then
rm -rf "$LAB"
ok "Lab removed"
else
warn "No lab found"
fi
echo
}

# ----------------------------
# REBUILD
# ----------------------------
rebuild_lab() {
reset_lab
start_lab
}

# ----------------------------
# CLI
# ----------------------------
case "$1" in
start)
start_lab
;;
reset)
reset_lab
;;
rebuild)
rebuild_lab
;;
*)
echo -e "${BOLD}Usage:${RESET}"
echo -e "  bash textManipulation.sh ${CYAN}start${RESET}    → create lab"
echo -e "  bash textManipulation.sh ${CYAN}reset${RESET}    → delete lab"
echo -e "  bash textManipulation.sh ${CYAN}rebuild${RESET}  → reset + start"
echo
;;
esac
