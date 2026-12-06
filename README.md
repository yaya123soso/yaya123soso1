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
- Windows : sur secteur, plus de veille même écran fermé (le PC reste joignable par RustDesk)
- ne change pas le mot de passe RustDesk si tu le relances
- **affiche à la fin tout ce qu'il faut rentrer sur l'iPhone** → note-le

### PC portable en Wi-Fi

Pas de réveil à distance possible (le Wake-on-LAN ne marche pas en Wi-Fi) : WOL / Wake Me Up ne servent à rien.
Seul RustDesk compte. `windows/rester-allume.bat` (double-clic) fait juste le réglage veille si tu ne veux pas relancer l'install.

Quand tu pars : portable **allumé, branché au chargeur, sur le Wi-Fi, écran entrouvert** (écran fermé, certains portables envoient une image noire).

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

## PC lent

Double-clic sur `windows/accelerer.bat` : vide les fichiers temporaires, remet le démarrage rapide si le PC n'est pas réveillé à distance, et affiche un bilan (RAM, disque, applis au démarrage, ce qui rame) avec quoi faire.
Rien n'est désinstallé.

## Sauvegarde avant de changer de disque

Branche une clé USB (nommée « clé » de préférence), puis double-clic sur `windows/sauvegarde.bat`.
Copie Bureau, Documents, Images, Musique, Vidéos, Téléchargements et les favoris des navigateurs dans `Sauvegarde-<PC>-<date>` sur la clé.
Pas les jeux. Ne supprime rien. Si la clé est trop petite, les derniers dossiers de la liste sont sautés et le bilan le dit.

## Passer au SSD (Windows, applis et jeux restent tels quels)

On copie tout le disque Windows sur le SSD, sans réinstaller.

1. Sauvegarde de sécurité : `windows/sauvegarde.bat`. Garde cette clé à part : ne la réutilise pas à l'étape 3, elle serait effacée.
2. Montage : PC éteint et débranché, SSD M.2 NVMe dans un emplacement M.2 de la carte mère. S'il n'apparaît pas dans Windows, essaie l'autre emplacement. Si un disque dur disparaît, change son câble SATA de prise.
3. Copie : Rescuezilla (gratuit) sur une **autre** clé USB → Clone → source = disque Windows actuel, destination = SSD. Repère-les par leur nom : les tailles se ressemblent, et la destination est effacée.
4. BIOS (`Suppr` au démarrage) : mettre le SSD (Windows Boot Manager) en premier.
5. Vérifier : `windows/accelerer.bat` doit afficher « Disque C: SSD ».
6. Ne touche pas à l'ancien disque pendant quelques jours, le temps de vérifier que tout va bien.

## 4. Depuis l'extérieur (4G)

RustDesk marche de partout, rien à configurer.

Le réveil, par contre, ne sort pas du réseau local. Options :
- ta box a une fonction Wake-on-LAN intégrée → utilise-la (regarde dans l'interface ou l'app de ta box)
- sinon : redirige le port UDP `9` de la box vers l'IP du PC (réservée en DHCP), et mets ton IP publique dans l'app WOL. Ça ne marche pas sur toutes les box.
