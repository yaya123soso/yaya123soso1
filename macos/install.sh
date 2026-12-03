#!/usr/bin/env bash
# Installe RustDesk et active le "reveil par acces reseau" sur Mac.
# Usage : bash install.sh   (sans sudo, il le demande quand il faut)
#
# Attention : sur Mac, le Wake-on-LAN marche depuis la VEILLE, pas depuis un Mac eteint.
set -euo pipefail

step() { printf '\n\033[36m==> %s\033[0m\n' "$*"; }
ok()   { printf '    \033[32m[OK]\033[0m %s\n' "$*"; }
die()  { printf '\033[31mErreur : %s\033[0m\n' "$*" >&2; exit 1; }

step "RustDesk"
if [[ -d /Applications/RustDesk.app ]]; then
  ok "Deja installe"
elif command -v brew >/dev/null; then
  brew install --cask rustdesk
  ok "Installe via Homebrew"
else
  if [[ $(uname -m) == arm64 ]]; then A=aarch64; else A=x86_64; fi
  json=$(curl -fsSL -H 'User-Agent: pc-remote-setup' \
    https://api.github.com/repos/rustdesk/rustdesk/releases/latest) || die "Impossible de joindre GitHub"
  url=$(grep -oE '"browser_download_url": *"[^"]+"' <<<"$json" \
    | cut -d'"' -f4 | grep -E "/rustdesk-[0-9][^/]*${A}\.dmg$" | head -n1 || true)
  [[ -n $url ]] || die "DMG RustDesk introuvable : https://github.com/rustdesk/rustdesk/releases"

  tmp=$(mktemp -d)
  trap 'rm -rf "$tmp"' EXIT
  echo "    Telechargement de ${url##*/}..."
  curl -fL --retry 3 -o "$tmp/rustdesk.dmg" "$url"
  mnt=$(hdiutil attach -nobrowse -readonly "$tmp/rustdesk.dmg" | awk -F'\t' '/\/Volumes\// {print $NF; exit}')
  cp -R "$mnt/RustDesk.app" /Applications/ 2>/dev/null || sudo cp -R "$mnt/RustDesk.app" /Applications/
  hdiutil detach "$mnt" -quiet || true
  ok "Installe dans /Applications"
fi

step "Reveil par le reseau"
sudo pmset -a womp 1
ok "Wake on Magic Packet active"

IFACE=$(route -n get default 2>/dev/null | awk '/interface:/ {print $2}' || true)
MAC="?"; IP="?"; BCAST="?"
if [[ -n $IFACE ]]; then
  MAC=$(ifconfig "$IFACE" | awk '/ether / {print $2; exit}')
  IP=$(ipconfig getifaddr "$IFACE" || echo "?")
  BCAST=$(ifconfig "$IFACE" | awk '/inet / {for (i = 1; i <= NF; i++) if ($i == "broadcast") {print $(i + 1); exit}}')
fi

open -a RustDesk || true

line="============================================================"
printf '\n\033[32m%s\n  A RENTRER SUR L'"'"'IPHONE\n%s\033[0m\n' "$line" "$line"
cat <<EOF
  App WOL / Wake Me Up
    Nom           : $(scutil --get ComputerName 2>/dev/null || hostname)
    Adresse MAC   : ${MAC:-?}
    Broadcast     : ${BCAST:-?}
    Port          : 9
    (IP du Mac    : ${IP:-?})
  App RustDesk
    ID + mot de passe : dans la fenetre RustDesk qui vient de s'ouvrir
EOF
printf '\033[32m%s\033[0m\n\033[33m  RESTE A FAIRE A LA MAIN\033[0m\n' "$line"
cat <<'EOF'
   1. Reglages Systeme > Confidentialite et securite : autorise RustDesk dans
      "Accessibilite" et "Enregistrement de l'ecran".
   2. RustDesk > Parametres > Securite : definis un mot de passe permanent.
   3. Le WOL reveille le Mac en veille (pas eteint) : mets-le en veille, pas OFF.
EOF
printf '\033[32m%s\033[0m\n' "$line"
