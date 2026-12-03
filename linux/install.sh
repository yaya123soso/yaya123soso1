#!/usr/bin/env bash
# Installe RustDesk et active le Wake-on-LAN sur un PC Linux
# (Debian/Ubuntu/Mint, Fedora, openSUSE, Arch/Manjaro).
#
# Usage :  sudo bash install.sh [mot_de_passe]
# Sans mot de passe, un mot de passe aleatoire est genere et affiche a la fin.
set -euo pipefail

if [[ $EUID -ne 0 ]]; then exec sudo bash "$0" "$@"; fi

step() { printf '\n\033[36m==> %s\033[0m\n' "$*"; }
ok()   { printf '    \033[32m[OK]\033[0m %s\n' "$*"; }
warn() { printf '    \033[33m[!]\033[0m  %s\n' "$*"; }
die()  { printf '\033[31mErreur : %s\033[0m\n' "$*" >&2; exit 1; }

PASSWORD="${1:-}"
if [[ -z $PASSWORD ]]; then
  PASSWORD=$(head -c 512 /dev/urandom | tr -dc 'a-km-zA-HJ-NP-Z2-9' | cut -c1-12)
fi

case "$(uname -m)" in
  x86_64|amd64)  ARCH=x86_64 ;;
  aarch64|arm64) ARCH=aarch64 ;;
  *) die "Architecture non supportee : $(uname -m)" ;;
esac

if   command -v apt-get >/dev/null; then PM=apt
elif command -v dnf     >/dev/null; then PM=dnf
elif command -v zypper  >/dev/null; then PM=zypper
elif command -v pacman  >/dev/null; then PM=pacman
else die "Distribution non supportee (il faut apt, dnf, zypper ou pacman)."
fi

# Installe des paquets depuis les depots
repo_install() {
  case $PM in
    apt)    DEBIAN_FRONTEND=noninteractive apt-get install -y "$@" ;;
    dnf)    dnf install -y "$@" ;;
    zypper) zypper --non-interactive install "$@" ;;
    pacman) pacman -S --needed --noconfirm "$@" ;;
  esac
}

# Installe un paquet telecharge (.deb/.rpm/.pkg.tar.zst)
file_install() {
  case $PM in
    apt)    DEBIAN_FRONTEND=noninteractive apt-get install -y "$1" ;;
    dnf)    dnf install -y "$1" ;;
    zypper) zypper --non-interactive --no-gpg-checks install --allow-unsigned-rpm "$1" ;;
    pacman) pacman -U --noconfirm "$1" ;;
  esac
}

step "Dependances"
[[ $PM == apt ]] && apt-get update -qq
repo_install curl ethtool iproute2 >/dev/null 2>&1 || repo_install curl ethtool >/dev/null
ok "curl, ethtool"

# 1. RustDesk -------------------------------------------------------------------
step "RustDesk"
if command -v rustdesk >/dev/null; then
  ok "Deja installe"
else
  case $PM in
    apt)    pattern="rustdesk-[0-9][^/]*${ARCH}\.deb$" ;;
    dnf)    pattern="rustdesk-[0-9][^/]*${ARCH}\.rpm$" ;;
    zypper) pattern="rustdesk-[0-9][^/]*${ARCH}-suse\.rpm$" ;;
    pacman) pattern="rustdesk-[0-9][^/]*${ARCH}\.pkg\.tar\.zst$" ;;
  esac
  release_json=$(curl -fsSL -H 'User-Agent: pc-remote-setup' \
    https://api.github.com/repos/rustdesk/rustdesk/releases/latest) \
    || die "Impossible de joindre GitHub"
  url=$(grep -oE '"browser_download_url": *"[^"]+"' <<<"$release_json" \
    | cut -d'"' -f4 | grep -E "/${pattern}" | head -n1 || true)
  [[ -n $url ]] || die "Paquet RustDesk introuvable pour $PM/$ARCH : https://github.com/rustdesk/rustdesk/releases"

  tmp=$(mktemp -d)
  trap 'rm -rf "$tmp"' EXIT
  pkg="$tmp/${url##*/}"
  echo "    Telechargement de ${url##*/}..."
  curl -fL --retry 3 -o "$pkg" "$url"
  file_install "$pkg"
  command -v rustdesk >/dev/null || die "RustDesk n'a pas pu etre installe."
  ok "Installe"
fi

if systemctl cat rustdesk.service >/dev/null 2>&1; then
  systemctl enable --now rustdesk.service >/dev/null 2>&1
  ok "Service actif : RustDesk demarre avec le PC, meme sans session ouverte"
  sleep 3
else
  warn "Service rustdesk introuvable : lance RustDesk une fois a la main"
fi

if rustdesk --password "$PASSWORD" >/dev/null 2>&1; then
  ok "Mot de passe permanent defini"
else
  warn "Mot de passe non defini : RustDesk > Parametres > Securite > mot de passe permanent"
fi

RD_ID=""
for _ in $(seq 1 20); do
  RD_ID=$(rustdesk --get-id 2>/dev/null | tail -n1 | tr -d '[:space:]' || true)
  [[ -n $RD_ID ]] && break
  sleep 2
done
RD_ID=${RD_ID:-"(ouvre RustDesk sur le PC pour voir l'ID)"}

# RustDesk ne gere pas l'ecran de connexion sous Wayland : on force X11 pour GDM
for f in /etc/gdm3/custom.conf /etc/gdm/custom.conf; do
  [[ -f $f ]] || continue
  if grep -qE '^[[:space:]]*WaylandEnable[[:space:]]*=[[:space:]]*false' "$f"; then
    continue
  elif grep -qE '^[[:space:]]*#?[[:space:]]*WaylandEnable[[:space:]]*=' "$f"; then
    sed -i -E 's/^[[:space:]]*#?[[:space:]]*WaylandEnable[[:space:]]*=.*/WaylandEnable=false/' "$f"
  elif grep -q '^\[daemon\]' "$f"; then
    sed -i '/^\[daemon\]/a WaylandEnable=false' "$f"
  else
    printf '\n[daemon]\nWaylandEnable=false\n' >>"$f"
  fi
  ok "Session X11 forcee ($f) : effectif au prochain redemarrage"
done

# 2. Wake-on-LAN ----------------------------------------------------------------
step "Wake-on-LAN"
is_wired() {
  local d="/sys/class/net/$1"
  [[ -e $d/device && ! -e $d/wireless && ! -e $d/phy80211 && $(cat "$d/type") == 1 ]]
}

IFACE=$(ip route show default 2>/dev/null \
  | awk '{for (i = 1; i < NF; i++) if ($i == "dev") { print $(i + 1); exit }}' || true)
if [[ -z $IFACE ]] || ! is_wired "$IFACE"; then
  IFACE=""
  for d in /sys/class/net/*; do
    if is_wired "${d##*/}"; then IFACE=${d##*/}; break; fi
  done
fi

MAC="?"; IP="?"; BCAST="?"
if [[ -z $IFACE ]]; then
  warn "Aucune carte Ethernet trouvee : le Wake-on-LAN ne marche pas en Wi-Fi."
else
  ETHTOOL=$(command -v ethtool)
  supports=$("$ETHTOOL" "$IFACE" 2>/dev/null | awk -F': ' '/Supports Wake-on/ {print $2}' || true)
  if [[ $supports != *g* ]]; then
    warn "$IFACE ne supporte pas le magic packet (Supports Wake-on: ${supports:-inconnu})"
  else
    "$ETHTOOL" -s "$IFACE" wol g

    # Reactivation a chaque demarrage
    cat >/etc/systemd/system/wol@.service <<EOF
[Unit]
Description=Wake-on-LAN sur %i
After=network-online.target
Wants=network-online.target

[Service]
Type=oneshot
ExecStart=$ETHTOOL -s %i wol g

[Install]
WantedBy=multi-user.target
EOF
    systemctl daemon-reload
    systemctl enable "wol@${IFACE}.service" >/dev/null 2>&1

    # NetworkManager remet le WOL a zero sinon
    if command -v nmcli >/dev/null && nmcli -t -f RUNNING general 2>/dev/null | grep -q running; then
      con=$(nmcli -g GENERAL.CONNECTION device show "$IFACE" 2>/dev/null || true)
      if [[ -n $con ]]; then
        nmcli connection modify "$con" 802-3-ethernet.wake-on-lan magic || true
      fi
    fi
    ok "WOL actif sur $IFACE (persistant)"
  fi

  MAC=$(cat "/sys/class/net/$IFACE/address")
  read -r IP BCAST < <(ip -4 -o addr show dev "$IFACE" \
    | awk '{ip = $4; b = "?"; for (i = 1; i < NF; i++) if ($i == "brd") b = $(i + 1); sub(/\/.*/, "", ip); print ip, b; exit}') || true
  IP=${IP:-?}; BCAST=${BCAST:-?}
fi

# 3. Infos a reporter sur l'iPhone ----------------------------------------------
line=$(printf '=%.0s' {1..60})
printf '\n\033[32m%s\n  A RENTRER SUR L'"'"'IPHONE\n%s\033[0m\n' "$line" "$line"
cat <<EOF
  App WOL / Wake Me Up
    Nom           : $(hostname)
    Adresse MAC   : $MAC
    Broadcast     : $BCAST
    Port          : 9
    (IP du PC     : $IP)
  App RustDesk
    ID            : $RD_ID
    Mot de passe  : $PASSWORD
EOF
printf '\033[32m%s\033[0m\n\033[33m  RESTE A FAIRE A LA MAIN\033[0m\n' "$line"
cat <<'EOF'
   1. BIOS (Suppr/F2 au demarrage) : active "Wake on LAN" /
      "Power On By PCI-E" / "Resume by PME", desactive "ErP"/"EuP".
   2. Garde le PC branche en Ethernet.
   3. Sous KDE/autre en Wayland : choisis une session X11 au login.
   4. Redemarre le PC.
EOF
printf '\033[32m%s\033[0m\n' "$line"
