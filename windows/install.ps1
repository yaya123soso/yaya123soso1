<#
    Installe RustDesk et active le Wake-on-LAN sur ce PC Windows.

    Le plus simple : double-clic sur installer.bat (a cote de ce fichier).
    Sinon, dans PowerShell :
        powershell -ExecutionPolicy Bypass -File .\install.ps1 [-Password "monMotDePasse"]

    Sans -Password, un mot de passe aleatoire est genere et affiche a la fin.
#>
param(
    [string]$Password
)

$ErrorActionPreference = 'Stop'
$ProgressPreference = 'SilentlyContinue'

function Write-Step($msg) { Write-Host "`n==> $msg" -ForegroundColor Cyan }
function Write-Ok($msg)   { Write-Host "    [OK] $msg" -ForegroundColor Green }
function Write-Warn($msg) { Write-Host "    [!]  $msg" -ForegroundColor Yellow }
function Exit-Script([int]$code) {
    Read-Host "`nAppuie sur Entree pour fermer" | Out-Null
    exit $code
}

# --- Relance en administrateur si besoin ---------------------------------------
$identity = [Security.Principal.WindowsIdentity]::GetCurrent()
$isAdmin = ([Security.Principal.WindowsPrincipal]$identity).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)
if (-not $isAdmin) {
    $argList = "-NoProfile -ExecutionPolicy Bypass -File `"$PSCommandPath`""
    if ($Password) { $argList += " -Password `"$Password`"" }
    Start-Process powershell.exe -Verb RunAs -ArgumentList $argList
    exit
}

# --- Utilitaires ---------------------------------------------------------------
function New-RandomPassword([int]$length = 12) {
    $chars = 'abcdefghjkmnpqrstuvwxyzABCDEFGHJKLMNPQRSTUVWXYZ23456789'
    $bytes = New-Object byte[] $length
    $rng = [Security.Cryptography.RandomNumberGenerator]::Create()
    $rng.GetBytes($bytes)
    -join ($bytes | ForEach-Object { $chars[$_ % $chars.Length] })
}

function Find-RustDesk {
    foreach ($p in @("$env:ProgramFiles\RustDesk\rustdesk.exe", "${env:ProgramFiles(x86)}\RustDesk\rustdesk.exe")) {
        if ($p -and (Test-Path $p)) { return $p }
    }
    return $null
}

function Install-RustDesk {
    if (Get-Command winget -ErrorAction SilentlyContinue) {
        Write-Host '    Installation via winget...'
        winget install --id RustDesk.RustDesk -e --silent --accept-source-agreements --accept-package-agreements | Out-Host
        if (Find-RustDesk) { return }
        Write-Warn 'winget a echoue, telechargement direct depuis GitHub'
    }

    [Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
    $rel = Invoke-RestMethod -Uri 'https://api.github.com/repos/rustdesk/rustdesk/releases/latest' -Headers @{ 'User-Agent' = 'pc-remote-setup' }
    $asset = $rel.assets | Where-Object { $_.name -match '^rustdesk-[\d.]+-x86_64\.msi$' } | Select-Object -First 1
    if (-not $asset) {
        $asset = $rel.assets | Where-Object { $_.name -match '^rustdesk-[\d.]+-x86_64\.exe$' } | Select-Object -First 1
    }
    if (-not $asset) { throw "Aucun installeur Windows trouve dans la release RustDesk $($rel.tag_name)" }

    $file = Join-Path $env:TEMP $asset.name
    Write-Host "    Telechargement de $($asset.name)..."
    Invoke-WebRequest -Uri $asset.browser_download_url -OutFile $file -UseBasicParsing

    if ($file -like '*.msi') {
        $p = Start-Process msiexec.exe -ArgumentList "/i `"$file`" /qn /norestart" -Wait -PassThru
    } else {
        $p = Start-Process $file -ArgumentList '--silent-install' -Wait -PassThru
    }
    if ($p.ExitCode -notin 0, 3010) { throw "Installation RustDesk echouee (code $($p.ExitCode))" }

    for ($i = 0; $i -lt 30 -and -not (Find-RustDesk); $i++) { Start-Sleep 1 }
}

# Un mot de passe permanent existe deja ? (pour ne pas le changer a chaque relance)
function Test-RustDeskPassword {
    $files = @(
        "$env:WINDIR\ServiceProfiles\LocalService\AppData\Roaming\RustDesk\config\RustDesk.toml",
        "$env:APPDATA\RustDesk\config\RustDesk.toml"
    )
    foreach ($f in $files) {
        if ((Test-Path $f) -and (Select-String -Path $f -Pattern "^\s*password\s*=\s*['""].+['""]" -Quiet -ErrorAction SilentlyContinue)) {
            return $true
        }
    }
    return $false
}

function Get-Broadcast([string]$ip, [int]$prefix) {
    $b = ([Net.IPAddress]::Parse($ip)).GetAddressBytes()
    for ($i = 0; $i -lt 4; $i++) {
        $netBits = [Math]::Max(0, [Math]::Min(8, $prefix - 8 * $i))
        $b[$i] = $b[$i] -bor (255 -shr $netBits)
    }
    [Net.IPAddress]::new($b).ToString()
}

# --- Programme principal -------------------------------------------------------
try {
    $isLaptop = [bool](Get-CimInstance Win32_Battery -ErrorAction SilentlyContinue)

    # 1. RustDesk ---------------------------------------------------------------
    Write-Step 'RustDesk'
    $exe = Find-RustDesk
    if ($exe) {
        Write-Ok "Deja installe : $exe"
    } else {
        Install-RustDesk
        $exe = Find-RustDesk
        if (-not $exe) { throw 'RustDesk introuvable apres installation.' }
        Write-Ok "Installe : $exe"
    }

    if (-not (Get-Service RustDesk -ErrorAction SilentlyContinue)) {
        & $exe --install-service | Out-Null
        for ($i = 0; $i -lt 30 -and -not (Get-Service RustDesk -ErrorAction SilentlyContinue); $i++) { Start-Sleep 1 }
    }
    $svc = Get-Service RustDesk -ErrorAction SilentlyContinue
    if ($svc) {
        Set-Service RustDesk -StartupType Automatic
        if ($svc.Status -ne 'Running') { Start-Service RustDesk }
        Write-Ok 'Service actif : RustDesk demarre avec Windows, meme sans session ouverte'
        Start-Sleep 3
    } else {
        Write-Warn 'Service absent : ouvre RustDesk > Parametres > Securite > Installer le service'
    }

    if ($Password -or -not (Test-RustDeskPassword)) {
        if (-not $Password) { $Password = New-RandomPassword }
        & $exe --password $Password | Out-Null
        Write-Ok 'Mot de passe permanent defini'
    } else {
        $Password = '(inchange : garde celui que tu as deja)'
        Write-Ok 'Mot de passe deja defini, inchange (option -Password pour le changer)'
    }

    $rdId = ''
    for ($i = 0; $i -lt 20 -and -not $rdId; $i++) {
        $rdId = (& $exe --get-id | Out-String).Trim()
        if (-not $rdId) { Start-Sleep 2 }
    }
    if (-not $rdId) { $rdId = '(ouvre RustDesk sur le PC pour voir l''ID)' }

    # 2. Wake-on-LAN ------------------------------------------------------------
    Write-Step 'Wake-on-LAN'
    $eth = @(Get-NetAdapter -Physical | Where-Object { $_.MediaType -eq '802.3' })
    $ethUp = @($eth | Where-Object { $_.Status -eq 'Up' })
    if ($ethUp.Count -gt 0) { $eth = $ethUp }

    if ($eth.Count -eq 0) {
        Write-Warn 'Aucune carte Ethernet : pas de reveil a distance (le Wake-on-LAN ne marche pas en Wi-Fi).'
    } elseif ($ethUp.Count -eq 0) {
        Write-Warn 'Aucun cable Ethernet branche : branche le PC en Ethernet, puis relance ce script.'
    }

    foreach ($a in $eth) {
        try {
            Set-NetAdapterPowerManagement -Name $a.Name -WakeOnMagicPacket Enabled -WakeOnPattern Disabled -NoRestart -ErrorAction Stop
            Write-Ok "$($a.Name) : reveil par magic packet autorise"
        } catch {
            Write-Warn "$($a.Name) : gestion d'alimentation non modifiable ($($_.Exception.Message))"
        }

        # Options avancees du pilote (noms internes, independants de la langue de Windows)
        #   *WakeOnMagicPacket  : Wake on Magic Packet
        #   S5WakeOnLan         : Realtek "Shutdown Wake-On-Lan" (reveil depuis PC eteint)
        #   EnablePME           : Intel "Enable PME"
        $props = @(Get-NetAdapterAdvancedProperty -Name $a.Name -ErrorAction SilentlyContinue)
        foreach ($kw in '*WakeOnMagicPacket', 'S5WakeOnLan', 'EnablePME', '*ModernStandbyWoLMagicPacket') {
            if ($props | Where-Object { $_.RegistryKeyword -eq $kw }) {
                try {
                    Set-NetAdapterAdvancedProperty -Name $a.Name -RegistryKeyword $kw -RegistryValue 1 -NoRestart -ErrorAction Stop
                    Write-Ok "$($a.Name) : $kw = active"
                } catch {
                    Write-Warn "$($a.Name) : $kw non modifiable"
                }
            }
        }

        try { $null = & powercfg /deviceenablewake "$($a.InterfaceDescription)" } catch { }
    }

    # Le demarrage rapide empeche souvent le reveil depuis un PC eteint.
    # Sans Ethernet il n'y a pas de reveil possible : on le garde, il accelere le demarrage.
    if ($eth.Count -gt 0) {
        Set-ItemProperty -Path 'HKLM:\SYSTEM\CurrentControlSet\Control\Session Manager\Power' -Name HiberbootEnabled -Value 0 -Type DWord
        Write-Ok 'Demarrage rapide de Windows desactive (sinon le WOL ne marche pas depuis PC eteint)'
    }

    # 3. Rester joignable -------------------------------------------------------
    Write-Step 'Rester joignable par RustDesk'
    & powercfg /change standby-timeout-ac 0 | Out-Null
    & powercfg /change hibernate-timeout-ac 0 | Out-Null
    & powercfg /setacvalueindex SCHEME_CURRENT SUB_BUTTONS LIDACTION 0 | Out-Null
    & powercfg /setactive SCHEME_CURRENT | Out-Null
    Write-Ok 'Branche au secteur : jamais de veille, meme ecran ferme (sur batterie : inchange)'

    # 4. Infos a reporter sur l'iPhone ------------------------------------------
    $mac = '?'; $ip = '?'; $bcast = '?'
    $main = $eth | Select-Object -First 1
    if ($main) {
        $mac = $main.MacAddress -replace '-', ':'
        $ipObj = Get-NetIPAddress -InterfaceIndex $main.ifIndex -AddressFamily IPv4 -ErrorAction SilentlyContinue |
            Where-Object { $_.IPAddress -notlike '169.254.*' } | Select-Object -First 1
        if ($ipObj) {
            $ip = $ipObj.IPAddress
            $bcast = Get-Broadcast $ipObj.IPAddress $ipObj.PrefixLength
        }
    }

    $line = '=' * 60
    Write-Host "`n$line" -ForegroundColor Green
    Write-Host '  A RENTRER SUR L''IPHONE' -ForegroundColor Green
    Write-Host $line -ForegroundColor Green
    Write-Host "  App RustDesk"
    Write-Host "    ID            : $rdId"
    Write-Host "    Mot de passe  : $Password"
    if ($mac -ne '?') {
        Write-Host "  App WOL / Wake Me Up"
        Write-Host "    Nom           : $env:COMPUTERNAME"
        Write-Host "    Adresse MAC   : $mac"
        Write-Host "    Broadcast     : $bcast"
        Write-Host "    Port          : 9"
        Write-Host "    (IP du PC     : $ip)"
    } else {
        Write-Host "  App WOL / Wake Me Up : inutile ici (pas d'Ethernet)"
    }
    Write-Host $line -ForegroundColor Green
    Write-Host '  RESTE A FAIRE A LA MAIN' -ForegroundColor Yellow
    if ($mac -ne '?') {
        Write-Host '   1. BIOS (Suppr/F2 au demarrage) : active "Wake on LAN" /'
        Write-Host '      "Power On By PCI-E" / "Resume by PME", desactive "ErP"/"EuP".'
        Write-Host '   2. Garde le PC branche en Ethernet.'
        Write-Host '   3. Redemarre le PC.'
    } elseif ($isLaptop) {
        Write-Host '   Quand tu pars : laisse le portable ALLUME, BRANCHE au chargeur,'
        Write-Host '   sur le Wi-Fi, ecran entrouvert. Ne l''eteins pas.'
    } else {
        Write-Host '   Pour l''allumer a distance : branche un cable Ethernet et relance,'
        Write-Host '   ou prise connectee + BIOS "Restore on AC Power Loss" = Power On.'
        Write-Host '   Sinon, laisse le PC allume.'
    }
    Write-Host $line -ForegroundColor Green
    Exit-Script 0
} catch {
    Write-Host "`nErreur : $($_.Exception.Message)" -ForegroundColor Red
    Exit-Script 1
}
