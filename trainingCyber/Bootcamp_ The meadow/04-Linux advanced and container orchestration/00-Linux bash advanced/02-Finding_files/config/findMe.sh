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
echo -e "\n${BOLD}${CYAN}=== Findings Lab ===${RESET}\n"
}

start_lab() {
title
info "Preparing lab environment..."
sleep 1

if [ -d "$LAB" ]; then
warn "Existing lab found → removing"
rm -rf "$LAB"
fi

mkdir -p "$LAB"/{bin,documents,secret/deep,scripts,findme}
cd "$LAB" || exit

info "Creating files..."

touch my-file.txt recent1.txt recent2.txt
touch findme/file1.txt findme/file2.txt
chmod 777 findme/file1.txt findme/file2.txt

echo "Edgar Allan Poe flag{poe_found}" > documents/poe.txt
echo "flag{password_master}" > secret/deep/password.txt

echo "flag{script_found}" > scripts/LaPlateforme-run.sh
chmod +x scripts/LaPlateforme-run.sh

cat << 'EOF' > "$BIN/LaPlateforme"
#!/bin/bash
echo "flag{which_master}"
EOF
chmod +x "$BIN/LaPlateforme"

if ! command -v nc &>/dev/null; then
warn "netcat not found → creating simulated nc"
cat << 'EOF' > "$BIN/nc"
#!/bin/bash
echo "nc simulated"
EOF
chmod +x "$BIN/nc"
fi

export PATH="$BIN:$PATH"

if command -v updatedb &>/dev/null; then
info "Updating file database..."
updatedb 2>/dev/null
fi

echo
ok "Lab ready"
echo -e "${DIM}Location:${RESET} ${CYAN}cd ~/linux-lab${RESET}"
echo
}

reset_lab() {
title
info "Resetting lab..."
sleep 1

if [ -d "$LAB" ]; then
rm -rf "$LAB"
ok "Lab removed"
else
warn "No lab found"
fi

echo
}

rebuild_lab() {
reset_lab
start_lab
}

# --- CLI ---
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
echo -e "  bash lab_find.sh ${CYAN}start${RESET}    → create lab"
echo -e "  bash lab_find.sh ${CYAN}reset${RESET}    → delete lab"
echo -e "  bash lab_find.sh ${CYAN}rebuild${RESET}  → reset + start"
echo
;;
esac