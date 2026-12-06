<#
    Sauvegarde tes fichiers perso sur une cle USB (pas les jeux).

    Le plus simple : double-clic sur sauvegarde.bat (a cote de ce fichier).
    Copie : Bureau, Documents, Images, Musique, Videos, Telechargements,
    et les favoris des navigateurs (Opera, Chrome, Edge).
    Ne supprime rien, ni sur le PC ni sur la cle.
    La cle choisie : celle dont le nom commence par "cl" (ex. "cle"),
    sinon la seule cle USB branchee.
#>
$ErrorActionPreference = 'SilentlyContinue'
$ProgressPreference = 'SilentlyContinue'

function Write-Step($msg) { Write-Host "`n==> $msg" -ForegroundColor Cyan }
function Write-Ok($msg)   { Write-Host "    [OK] $msg" -ForegroundColor Green }
function Write-Warn($msg) { Write-Host "    [!]  $msg" -ForegroundColor Yellow }
function Exit-Script([int]$code) {
    Read-Host "`nAppuie sur Entree pour fermer" | Out-Null
    exit $code
}

function Format-Size([double]$bytes) {
    if ($bytes -ge 1GB) { return '{0:N1} Go' -f ($bytes / 1GB) }
    return '{0:N0} Mo' -f ($bytes / 1MB)
}

# Taille d'un dossier, sans suivre les raccourcis systeme (jonctions)
function Get-FolderSize([string]$path) {
    $total = 0L
    $stack = New-Object System.Collections.Stack
    $stack.Push($path)
    while ($stack.Count -gt 0) {
        $dir = New-Object IO.DirectoryInfo ([string]$stack.Pop())
        try {
            foreach ($f in $dir.EnumerateFiles()) { $total += $f.Length }
            foreach ($d in $dir.EnumerateDirectories()) {
                if (-not ($d.Attributes -band [IO.FileAttributes]::ReparsePoint)) { $stack.Push($d.FullName) }
            }
        } catch { }
    }
    return $total
}

# Un clic dans la fenetre met le script en pause ("Selection") : on coupe ce mode
try {
    Add-Type -Namespace Win32 -Name ConsoleMode -MemberDefinition @'
[DllImport("kernel32.dll")] public static extern IntPtr GetStdHandle(int nStdHandle);
[DllImport("kernel32.dll")] public static extern bool GetConsoleMode(IntPtr hConsoleHandle, out uint lpMode);
[DllImport("kernel32.dll")] public static extern bool SetConsoleMode(IntPtr hConsoleHandle, uint dwMode);
'@
    $hIn = [Win32.ConsoleMode]::GetStdHandle(-10)
    [uint32]$mode = 0
    if ([Win32.ConsoleMode]::GetConsoleMode($hIn, [ref]$mode)) {
        [void][Win32.ConsoleMode]::SetConsoleMode($hIn, [uint32](($mode -band 0xFFBF) -bor 0x80))
    }
} catch { }

# 1. La cle -----------------------------------------------------------------------
Write-Step 'Recherche de la cle USB'
$vols = @(Get-Volume | Where-Object { $_.DriveLetter -and "$($_.DriveLetter):" -ne $env:SystemDrive })
$key = $vols | Where-Object { $_.FileSystemLabel -match '^cl' } | Select-Object -First 1
if (-not $key) {
    $removable = @($vols | Where-Object { $_.DriveType -eq 'Removable' })
    if ($removable.Count -eq 1) { $key = $removable[0] }
    elseif ($removable.Count -eq 0) {
        Write-Warn 'Aucune cle USB trouvee : branche-la, puis relance.'
        Exit-Script 1
    } else {
        $list = ($removable | ForEach-Object { "$($_.DriveLetter): $($_.FileSystemLabel)" }) -join ', '
        Write-Warn "Plusieurs cles USB ($list) : laisse seulement celle de la sauvegarde, puis relance."
        Exit-Script 1
    }
}
$root = "$($key.DriveLetter):\"
$fat32 = [string]$key.FileSystem -eq 'FAT32'
Write-Ok "Cle $root ($($key.FileSystemLabel), $($key.FileSystem)) : $(Format-Size $key.SizeRemaining) libres sur $(Format-Size $key.Size)"

$dest = Join-Path $root ("Sauvegarde-$env:COMPUTERNAME-" + (Get-Date -Format 'yyyy-MM-dd'))
New-Item -ItemType Directory -Path $dest -Force | Out-Null
if (-not (Test-Path -LiteralPath $dest)) {
    Write-Warn "Impossible d'ecrire sur la cle (protegee en ecriture ?)"
    Exit-Script 1
}
$log = Join-Path $dest 'journal.txt'

# 2. Ce qu'on sauvegarde ------------------------------------------------------------
$dlGuid = '{374DE290-123F-4565-9164-39C4925E467B}'
$downloads = (Get-ItemProperty 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Explorer\Shell Folders' -Name $dlGuid).$dlGuid
if (-not $downloads) { $downloads = Join-Path $env:USERPROFILE 'Downloads' }

# Dans l'ordre d'importance : si la cle est pleine, ce sont les derniers qui sautent
$sources = @(
    @{ Name = 'Bureau';          Path = [Environment]::GetFolderPath('Desktop') },
    @{ Name = 'Documents';       Path = [Environment]::GetFolderPath('MyDocuments') },
    @{ Name = 'Images';          Path = [Environment]::GetFolderPath('MyPictures') },
    @{ Name = 'Musique';         Path = [Environment]::GetFolderPath('MyMusic') },
    @{ Name = 'Videos';          Path = [Environment]::GetFolderPath('MyVideos') },
    @{ Name = 'Telechargements'; Path = $downloads }
)

Write-Step 'Calcul de la taille (1 a 2 minutes)'
$seen = @{}
foreach ($s in $sources) {
    $s.Size = 0
    if ($s.Path -and -not $seen.ContainsKey($s.Path) -and (Test-Path -LiteralPath $s.Path)) {
        $seen[$s.Path] = $true
        $s.Size = Get-FolderSize $s.Path
    }
    Write-Host ('    {0,-16} {1}' -f $s.Name, (Format-Size $s.Size))
}

# 3. Copie ----------------------------------------------------------------------------
Write-Step 'Copie sur la cle : ca peut etre long, laisse la fenetre ouverte'
$copied  = New-Object System.Collections.Generic.List[string]
$skipped = New-Object System.Collections.Generic.List[string]
$failed  = New-Object System.Collections.Generic.List[string]
foreach ($s in $sources) {
    if (-not $s.Size) { continue }
    $free = (Get-Volume -DriveLetter $key.DriveLetter).SizeRemaining
    if ($s.Size -gt ($free - 200MB)) {
        $skipped.Add("$($s.Name) ($(Format-Size $s.Size))")
        Write-Warn "$($s.Name) : pas assez de place sur la cle, saute"
        continue
    }
    Write-Host "    Copie de $($s.Name) ($(Format-Size $s.Size))... " -NoNewline
    $rcArgs = @($s.Path, (Join-Path $dest $s.Name), '/E', '/XJ', '/R:1', '/W:1', '/COPY:DAT', '/DCOPY:T',
        '/NP', '/NFL', '/NDL', '/XF', 'desktop.ini', 'thumbs.db', "/UNILOG+:$log")
    if ($fat32) { $rcArgs += '/MAX:4294967295' }
    & robocopy.exe @rcArgs | Out-Null
    if ($LASTEXITCODE -lt 8) {
        Write-Host 'OK' -ForegroundColor Green
        $copied.Add($s.Name)
    } else {
        Write-Host 'des fichiers n''ont pas pu etre copies' -ForegroundColor Yellow
        $failed.Add($s.Name)
    }
}

# 4. Favoris des navigateurs -----------------------------------------------------------
Write-Step 'Favoris des navigateurs'
$browsers = @(
    @{ Name = 'Opera';  Base = Join-Path $env:APPDATA 'Opera Software' },
    @{ Name = 'Chrome'; Base = Join-Path $env:LOCALAPPDATA 'Google\Chrome\User Data' },
    @{ Name = 'Edge';   Base = Join-Path $env:LOCALAPPDATA 'Microsoft\Edge\User Data' }
)
$anyBookmarks = $false
foreach ($b in $browsers) {
    if (-not (Test-Path -LiteralPath $b.Base)) { continue }
    $files = @(Get-ChildItem -LiteralPath $b.Base -Filter 'Bookmarks' -File -Recurse -Depth 3)
    foreach ($f in $files) {
        $rel = $f.DirectoryName.Substring($b.Base.Length).Trim('\') -replace '\\', '_'
        $target = Join-Path $dest "Favoris\$($b.Name)\$rel"
        New-Item -ItemType Directory -Path $target -Force | Out-Null
        Copy-Item -LiteralPath $f.FullName -Destination $target -Force
    }
    if ($files.Count -gt 0) {
        Write-Ok "$($b.Name) : $($files.Count) fichier(s) de favoris"
        $anyBookmarks = $true
    }
}
if (-not $anyBookmarks) { Write-Ok 'Aucun favori trouve' }

# 5. Bilan -----------------------------------------------------------------------------
$line = '=' * 60
Write-Host "`n$line" -ForegroundColor Green
Write-Host "  SAUVEGARDE TERMINEE : $dest" -ForegroundColor Green
Write-Host $line -ForegroundColor Green
if ($copied.Count)  { Write-Host "  Copie         : $($copied -join ', ')" }
if ($skipped.Count) { Write-Host "  Pas la place  : $($skipped -join ', ')" -ForegroundColor Yellow }
if ($failed.Count)  { Write-Host "  A verifier    : $($failed -join ', ') (details dans journal.txt)" -ForegroundColor Yellow }
if ($fat32)         { Write-Host '  Cle en FAT32  : les fichiers de plus de 4 Go n''ont pas ete copies' -ForegroundColor Yellow }
Write-Host "  Place restante sur la cle : $(Format-Size (Get-Volume -DriveLetter $key.DriveLetter).SizeRemaining)"
Write-Host $line -ForegroundColor Green
Write-Host '  - Mots de passe des navigateurs : pas copiables. Active la'
Write-Host '    synchronisation de ton compte Opera pour les garder.'
Write-Host '  - Avant de retirer la cle : clic droit dessus > Ejecter.'
Write-Host $line -ForegroundColor Green
Exit-Script 0
