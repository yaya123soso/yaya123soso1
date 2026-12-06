<#
    PC lent ? Nettoyage sans risque + bilan de ce qui ralentit.

    Le plus simple : double-clic sur accelerer.bat (a cote de ce fichier).
    Ne desinstalle rien et ne touche pas a tes fichiers perso :
      - vide les fichiers temporaires
      - remet le demarrage rapide de Windows si ce PC n'est pas allume a distance
      - affiche un bilan a prendre en photo
#>
$ErrorActionPreference = 'SilentlyContinue'
$ProgressPreference = 'SilentlyContinue'

function Write-Step($msg) { Write-Host "`n==> $msg" -ForegroundColor Cyan }
function Write-Ok($msg)   { Write-Host "    [OK] $msg" -ForegroundColor Green }

# --- Relance en administrateur si besoin ---------------------------------------
$identity = [Security.Principal.WindowsIdentity]::GetCurrent()
$isAdmin = ([Security.Principal.WindowsPrincipal]$identity).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)
if (-not $isAdmin) {
    Start-Process powershell.exe -Verb RunAs -ArgumentList "-NoProfile -ExecutionPolicy Bypass -File `"$PSCommandPath`""
    exit
}

function Format-Size([double]$bytes) {
    if ($bytes -ge 1GB) { return '{0:N1} Go' -f ($bytes / 1GB) }
    return '{0:N0} Mo' -f ($bytes / 1MB)
}

# Appli desactivee dans Gestionnaire des taches > Applications de demarrage ?
function Test-StartupDisabled([string]$name) {
    foreach ($hive in 'HKCU:', 'HKLM:') {
        foreach ($sub in 'Run', 'Run32', 'StartupFolder') {
            $path = "$hive\Software\Microsoft\Windows\CurrentVersion\Explorer\StartupApproved\$sub"
            foreach ($n in $name, "$name.lnk") {
                $v = (Get-ItemProperty -Path $path -Name $n).$n
                if ($v -is [byte[]] -and $v.Length -gt 0 -and ($v[0] -band 1)) { return $true }
            }
        }
    }
    return $false
}

$tips = New-Object System.Collections.Generic.List[string]

# 1. Fichiers temporaires --------------------------------------------------------
Write-Step 'Nettoyage des fichiers temporaires'
$freeBefore = (Get-PSDrive C).Free
foreach ($dir in @($env:TEMP, "$env:WINDIR\Temp")) {
    if ($dir -and $dir -match '\\Temp\\?$' -and (Test-Path -LiteralPath $dir)) {
        Get-ChildItem -LiteralPath $dir -Force | Remove-Item -Recurse -Force
    }
}
$freed = [Math]::Max(0, (Get-PSDrive C).Free - $freeBefore)
Write-Ok "$(Format-Size $freed) liberes (les fichiers en cours d'utilisation sont laisses)"

# 2. Demarrage rapide ------------------------------------------------------------
Write-Step 'Demarrage rapide de Windows'
$powerKey = 'HKLM:\SYSTEM\CurrentControlSet\Control\Session Manager\Power'
$hasEth = @(Get-NetAdapter -Physical | Where-Object { $_.MediaType -eq '802.3' }).Count -gt 0
$hiberboot = (Get-ItemProperty -Path $powerKey -Name HiberbootEnabled).HiberbootEnabled
if ($hasEth -and $hiberboot -eq 0) {
    Write-Ok 'Laisse coupe : il le faut pour allumer ce PC a distance (Wake-on-LAN)'
} elseif ($hasEth) {
    Write-Ok 'Actif, laisse tel quel'
} elseif ($hiberboot -eq 1) {
    Write-Ok 'Deja actif'
} else {
    Set-ItemProperty -Path $powerKey -Name HiberbootEnabled -Value 1 -Type DWord
    Write-Ok 'Reactive : le PC demarrera plus vite'
}

# 3. Bilan -----------------------------------------------------------------------
Write-Step 'Analyse en cours (environ 10 secondes)'

$cs  = Get-CimInstance Win32_ComputerSystem
$os  = Get-CimInstance Win32_OperatingSystem
$cpu = Get-CimInstance Win32_Processor | Select-Object -First 1

# Memoire vive
$ramTotal = [double]$os.TotalVisibleMemorySize * 1KB
$ramFree  = [double]$os.FreePhysicalMemory * 1KB
$ramPct = 0
if ($ramTotal -gt 0) { $ramPct = [int](100 * (1 - $ramFree / $ramTotal)) }
if ($ramTotal -gt 0 -and $ramTotal -lt 7GB) {
    $tips.Add("Seulement $(Format-Size $ramTotal) de RAM : c'est peu pour Windows 11, en ajouter aiderait")
} elseif ($ramPct -ge 85) {
    $tips.Add("RAM pleine a $ramPct % : ferme les applis qui en prennent le plus (ligne 'Gourmands')")
}

# Disque systeme
$vol = Get-CimInstance Win32_LogicalDisk -Filter "DeviceID='$env:SystemDrive'"
$freePct = -1
if ($vol.Size) { $freePct = [int](100 * $vol.FreeSpace / $vol.Size) }
$diskType = '?'; $diskHealth = '?'
$part = Get-Partition -DriveLetter $env:SystemDrive.TrimEnd(':') | Select-Object -First 1
if ($part) {
    $pd = Get-PhysicalDisk | Where-Object { $_.DeviceId -eq [string]$part.DiskNumber } | Select-Object -First 1
    if ($pd) { $diskType = [string]$pd.MediaType; $diskHealth = [string]$pd.HealthStatus }
}
if ($diskType -eq 'HDD') {
    $tips.Add('Disque dur mecanique (HDD) : cause n.1 de lenteur. Le remplacer par un SSD change tout')
}
if ($freePct -ge 0 -and $freePct -lt 15) {
    $tips.Add("Disque presque plein ($freePct % libre) : Parametres > Systeme > Stockage")
}
if ($diskHealth -notin '?', 'Healthy', '') {
    $tips.Add("Disque en mauvaise sante ($diskHealth) : sauvegarde tes fichiers vite")
}

# Windows
$cv = Get-ItemProperty 'HKLM:\SOFTWARE\Microsoft\Windows NT\CurrentVersion'
$build = "$($cv.CurrentBuild).$($cv.UBR)"
$uiBranch = (Get-ItemProperty 'HKLM:\SOFTWARE\Microsoft\WindowsSelfHost\UI\Selection' -Name UIBranch).UIBranch
$insider = ($cv.BuildLabEx -match 'prerelease') -or [bool]$uiBranch
if ($insider) {
    $tips.Add('Windows en version Insider (pre-version de test) : souvent plus lente ou buguee')
}

# Depuis quand il tourne, et duree du dernier demarrage
$upDays = -1
if ($os.LastBootUpTime) { $upDays = [int][Math]::Floor(((Get-Date) - $os.LastBootUpTime).TotalDays) }
if ($upDays -ge 7) {
    $tips.Add("Pas redemarre depuis $upDays jours : Demarrer > Redemarrer (pas Arreter)")
}
$bootSec = $null
$ev = Get-WinEvent -FilterHashtable @{ LogName = 'Microsoft-Windows-Diagnostics-Performance/Operational'; Id = 100 } -MaxEvents 1
if ($ev) {
    $d = ([xml]$ev.ToXml()).Event.EventData.Data | Where-Object { $_.Name -eq 'BootTime' }
    if ($d) { $bootSec = [int]([double]$d.InnerText / 1000) }
}

# Applis lancees au demarrage
$startup = @(Get-CimInstance Win32_StartupCommand |
    Where-Object { $_.Name -and $_.Name -notmatch '^desktop(\.ini)?$' -and -not (Test-StartupDisabled $_.Name) } |
    Select-Object -ExpandProperty Name -Unique)
if ($startup.Count -ge 6) {
    $tips.Add("$($startup.Count) applis se lancent au demarrage : Ctrl+Maj+Echap > Applications de demarrage > desactive celles qui ne servent pas")
}
if ($bootSec -and $bootSec -ge 60) {
    $tips.Add("Demarrage lent ($bootSec s) : moins d'applis au demarrage aidera")
}

# Applis qui prennent le plus de RAM (toutes fenetres d'une meme appli additionnees)
$skip = 'Idle', 'System', 'Registry', 'Memory Compression', 'Secure System'
$topRam = Get-Process | Where-Object { $_.ProcessName -notin $skip } | Group-Object ProcessName | ForEach-Object {
    [pscustomobject]@{ Name = $_.Name; Mem = [double]($_.Group | Measure-Object WorkingSet64 -Sum).Sum }
} | Sort-Object Mem -Descending | Select-Object -First 5

# Applis qui prennent le plus de processeur, mesure sur 3 secondes
$t1 = @{}
Get-Process | ForEach-Object { if ($null -ne $_.CPU) { $t1[$_.Id] = $_.CPU } }
Start-Sleep -Seconds 3
$cores = [Environment]::ProcessorCount
$topCpu = Get-Process | Where-Object { $_.Id -ne $PID -and $_.ProcessName -notin $skip -and $t1.ContainsKey($_.Id) -and $null -ne $_.CPU } |
    ForEach-Object { [pscustomobject]@{ Name = $_.ProcessName; Sec = $_.CPU - $t1[$_.Id] } } |
    Group-Object Name | ForEach-Object {
        [pscustomobject]@{ Name = $_.Name; Pct = [int](100 * ($_.Group | Measure-Object Sec -Sum).Sum / 3 / $cores) }
    } | Sort-Object Pct -Descending | Select-Object -First 3
$hog = $topCpu | Where-Object { $_.Pct -ge 40 } | Select-Object -First 1
if ($hog) {
    $tips.Add("$($hog.Name) prend $($hog.Pct) % du processeur en continu : c'est lui qui rame")
}

# Antivirus
$av = @(Get-CimInstance -Namespace root/SecurityCenter2 -ClassName AntiVirusProduct |
    Select-Object -ExpandProperty displayName -Unique)
$otherAv = @($av | Where-Object { $_ -notmatch 'Defender' })
if ($otherAv.Count -gt 0) {
    $tips.Add("Antivirus en plus de celui de Windows ($($otherAv -join ', ')) : s'il etait preinstalle, desinstalle-le, Windows Defender suffit")
}

# Alimentation
$bat = Get-CimInstance Win32_Battery | Select-Object -First 1
if ($bat -and $bat.BatteryStatus -eq 1) {
    $tips.Add('Sur batterie, Windows bride le PC : branche le chargeur')
}
if ((& powercfg /getactivescheme | Out-String) -match 'a1841308-3541-4fab-bc81-f71556f20b4a') {
    $tips.Add("Mode economie d'energie actif : Parametres > Systeme > Alimentation > Mode d'alimentation > Performances")
}

# --- Affichage -----------------------------------------------------------------
$ramList = ($topRam | ForEach-Object { "$($_.Name) $(Format-Size $_.Mem)" }) -join ', '
$cpuList = ($topCpu | ForEach-Object { "$($_.Name) $($_.Pct) %" }) -join ', '
$startList = ($startup | Select-Object -First 10) -join ', '
if ($startup.Count -gt 10) { $startList += ', ...' }
$bootText = 'inconnu'
if ($bootSec) { $bootText = "$bootSec s" }
$avText = 'aucun detecte'
if ($av.Count) { $avText = $av -join ', ' }
$insiderText = ''
if ($insider) { $insiderText = ' (Insider)' }

$line = '=' * 60
Write-Host "`n$line" -ForegroundColor Green
Write-Host '  BILAN : prends cet ecran en photo' -ForegroundColor Green
Write-Host $line -ForegroundColor Green
Write-Host "  PC          : $($cs.Manufacturer) $($cs.Model)"
Write-Host "  Processeur  : $("$($cpu.Name)".Trim()) ($($cpu.NumberOfCores) coeurs)"
Write-Host "  RAM         : $(Format-Size $ramTotal), utilisee a $ramPct %"
Write-Host "  Disque C:   : $diskType, $(Format-Size $vol.FreeSpace) libres sur $(Format-Size $vol.Size) ($freePct %), etat $diskHealth"
Write-Host "  Windows     : $($os.Caption), build $build$insiderText"
Write-Host "  Allume      : depuis $upDays jours, dernier demarrage en $bootText"
Write-Host "  Demarrage   : $($startup.Count) applis : $startList"
Write-Host "  Gourmands   : $ramList"
Write-Host "  Processeur  : $cpuList"
Write-Host "  Antivirus   : $avText"
Write-Host $line -ForegroundColor Green
Write-Host '  A FAIRE' -ForegroundColor Yellow
if ($tips.Count -eq 0) {
    Write-Host '   Rien de grave trouve. Redemarre une fois (Demarrer > Redemarrer).'
} else {
    foreach ($t in $tips) { Write-Host "   - $t" }
}
Write-Host $line -ForegroundColor Green
Read-Host "`nAppuie sur Entree pour fermer" | Out-Null
