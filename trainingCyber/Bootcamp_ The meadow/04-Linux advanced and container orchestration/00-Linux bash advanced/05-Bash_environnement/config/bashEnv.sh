#!/bin/bash

LAB="$HOME/env-lab"

RESET="\033[0m"
BOLD="\033[1m"
GREEN="\033[32m"
BLUE="\033[34m"
YELLOW="\033[33m"
CYAN="\033[36m"

info(){ echo -e "${BLUE}[*]${RESET} $1"; }
ok(){ echo -e "${GREEN}[+]${RESET} $1"; }
warn(){ echo -e "${YELLOW}[!]${RESET} $1"; }

title(){
echo -e "\n${BOLD}${CYAN}=== Environment & History Investigation Lab ===${RESET}\n"
}

# --------------------------------------------------
start_lab(){
title
info "Building realistic environment..."
sleep 1

mkdir -p "$LAB"

info "Injecting environment variables..."

BLOCK_START="# === ENV LAB START ==="
BLOCK_END="# === ENV LAB END ==="

# éviter duplication
sed -i "/$BLOCK_START/,/$BLOCK_END/d" "$HOME/.bashrc"

cat <<EOF >> "$HOME/.bashrc"

$BLOCK_START
export FLAG="flag{env_mastery}"
export API_KEY="sk_live_98sd7f"
export DB_PASS="root:SuperPassword"
export DEV_MODE="true"
export AWS_ACCESS_KEY="AKIAIOSFODNN7"
export AWS_SECRET="wJalrXUtnFEMI"
export INTERNAL_TOKEN="token_dev_455"
export BACKUP_SERVER="10.0.0.5"
export SSH_TARGET="admin@192.168.56.10"
export LOG_LEVEL="debug"
export PERSISTENT_VAR="flag{persistent_env}"
$BLOCK_END
EOF

ok "ENV vars added to .bashrc"

# recharge env pour session actuelle
source "$HOME/.bashrc"


info "Injecting history..."

HIST="$HOME/.bash_history"

cat <<EOF >> "$HIST"
ls
cd /var/www
nano config.php
cat config.php
ssh admin@10.0.0.5
scp backup.sql root@192.168.1.20:/root/
mysql -u root -pSuperPassword
ps aux | grep apache
rm secret.txt
curl http://internal-api.local
export TEMP_TOKEN=abc123
docker ps
docker exec -it web bash
sudo su
cd /root
ls
cat id_rsa
exit
echo "flag{history_found}"
EOF

# recharge de l'historique bcs SHELL expansion when start
history -r

ok "History populated"

echo
ok "Lab ready"
echo -e "${CYAN}If variables not visible run:${RESET}"
echo "source ~/.bashrc"
echo
}


reset_lab(){
title
info "Cleaning environment..."

BLOCK_START="# === ENV LAB START ==="
BLOCK_END="# === ENV LAB END ==="

sed -i "/$BLOCK_START/,/$BLOCK_END/d" "$HOME/.bashrc"

unset FLAG API_KEY DB_PASS DEV_MODE AWS_ACCESS_KEY AWS_SECRET INTERNAL_TOKEN

ok "Env cleaned"
echo
}

# --------------------------------------------------
rebuild_lab(){
reset_lab
start_lab
}


case "$1" in
start) start_lab ;;
reset) reset_lab ;;
rebuild) rebuild_lab ;;
*)
echo "Usage: bash envLab.sh {start|reset|rebuild}"
;;
esac

