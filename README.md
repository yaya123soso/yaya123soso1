# Allumer et contrôler le PC depuis l'iPhone

WOL / Wake Me Up (réveil du PC) + RustDesk (contrôle à distance).

Les apps iPhone sont déjà installées. Ce repo fait le côté **PC**.

## 1. Sur le PC

Récupère ce repo sur le PC (GitHub → ce repo → **Code → Download ZIP**), dézippe, puis :

| PC      | Commande |
|---------|----------|
| Windows | double-clic sur `windows/installer.bat` → **Oui** à la demande admin |
| Linux   | `sudo bash linux/install.sh` |
| Mac     | `bash macos/install.sh` |

Mot de passe RustDesk au choix : `installer.bat -Password "tonMdp"` / `sudo bash linux/install.sh tonMdp`.
Sans ça, il en génère un.

Le script :
- installe RustDesk en service (accessible même sans session ouverte), avec un mot de passe permanent
- active le Wake-on-LAN sur la carte Ethernet (pilote + système, persistant)
- Windows : coupe le démarrage rapide (sinon le WOL ne marche pas depuis PC éteint)
- Linux : force X11 sur GDM (RustDesk gère mal Wayland)
- **affiche à la fin tout ce qu'il faut rentrer sur l'iPhone** → note-le

## 2. BIOS (une fois, à la main)

Au démarrage du PC, `Suppr` ou `F2` :
- active `Wake on LAN` / `Power On By PCI-E` / `Resume by PME` (le nom change selon la carte mère)
- désactive `ErP` / `EuP` / `Deep Sleep`
- `F10` pour sauvegarder

Le PC doit être en **Ethernet** : pas de WOL en Wi-Fi.

## 3. iPhone

**WOL** ou **Wake Me Up** (une seule suffit), ajoute un appareil :
- Adresse MAC : celle affichée par le script
- Adresse / broadcast : celle affichée (ex `192.168.1.255`)
- Port : `9`

**RustDesk** : tape l'ID → Connecter → mot de passe.

Test : éteins le PC, iPhone sur le Wi-Fi de la maison → WOL → attends ~30 s → RustDesk.

## 4. Depuis l'extérieur (4G)

RustDesk marche de partout, rien à configurer.

Le réveil, par contre, ne sort pas du réseau local. Options :
- ta box a une fonction Wake-on-LAN intégrée → utilise-la (regarde dans l'interface ou l'app de ta box)
- sinon : redirige le port UDP `9` de la box vers l'IP du PC (réservée en DHCP), et mets ton IP publique dans l'app WOL. Ça ne marche pas sur toutes les box.
