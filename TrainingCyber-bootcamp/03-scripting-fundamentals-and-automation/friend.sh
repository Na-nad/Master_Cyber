#!/usr/bin/env bash

# Fichier de blagues (1 blague = 1 ligne)
JOKES_FILE="./jokes.txt"

# --- Fonctions ---
tell_joke() {
  shuf -n 1 "$JOKES_FILE"
}

tell_time() {
  date
}

calc() {
  local input="$1"
  local expr="${input// /}"   # supprime les espaces

  # Autorise uniquement chiffres et opérateurs simples
  if [[ "$expr" =~ ^[0-9+*/().-]+$ ]]; then
    echo $((expr))
  else
    echo "Je ne peux calculer que des entiers avec + - * / et (). Ex: 4+5, 10/2, (3+2)*4"
  fi
}

help_msg() {
  echo "Commandes : blague | heure | date | 4 + 5 | quit"
}

respond() {
  local input="$1"
  input="$(echo "$input" | sed 's/^[[:space:]]*//;s/[[:space:]]*$//')"

  case "$input" in
    "" ) return 0 ;;
    help ) help_msg ;;
    blague ) tell_joke ;;
    heure|date ) tell_time ;;
    quit|exit ) return 1 ;;
    * ) calc "$input" ;;
  esac

  return 0
}

# --- Mode non interactif ---
if [[ $# -gt 0 ]]; then
  respond "$*"
  exit $?
fi

# --- Mode interactif ---
echo "Salut ! Je suis ton ami 🙂"
echo "Tape : blague | heure | 4 + 5 | quit"

while true; do
  echo -n "> "
  IFS= read -r line || break
  respond "$line" || break
done

echo "À bientôt !"

