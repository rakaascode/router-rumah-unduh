# Memasang Router Rumah untuk pengguna ini saja, tanpa hak administrator.
param([string]$Aksi = '')
$ErrorActionPreference = 'Stop'

$tujuan = Join-Path $env:LOCALAPPDATA 'Programs\RouterRumah'
$exe = Join-Path $tujuan 'router-rumah.exe'
$ikon = Join-Path $tujuan 'ikon.ico'
$pintasan = @{
    Desktop  = Join-Path ([Environment]::GetFolderPath('Desktop')) 'Router Rumah.lnk'
    Menu     = Join-Path ([Environment]::GetFolderPath('Programs')) 'Router Rumah.lnk'
    Otomatis = Join-Path ([Environment]::GetFolderPath('Startup')) 'Router Rumah.lnk'
}

if (Get-Process -Name 'router-rumah', 'router-rumah-windows' -ErrorAction SilentlyContinue) {
    Write-Host 'Router Rumah sedang berjalan. Tutup dulu jendelanya, lalu jalankan pemasang ini lagi.'
    exit 1
}

if ($Aksi -eq 'hapus') {
    foreach ($p in $pintasan.Values) { if (Test-Path $p) { Remove-Item $p } }
    foreach ($f in @($exe, "$exe.lama", $ikon)) { if (Test-Path $f) { Remove-Item $f } }
    Write-Host 'Router Rumah dihapus. Nama perangkat dan riwayat di %AppData%\router-rumah dibiarkan.'
    exit 0
}

New-Item -ItemType Directory -Force -Path $tujuan | Out-Null
Copy-Item (Join-Path $PSScriptRoot 'router-rumah-windows.exe') $exe -Force
Copy-Item (Join-Path $PSScriptRoot 'ikon.ico') $ikon -Force

$shell = New-Object -ComObject WScript.Shell
foreach ($nama in $pintasan.Keys) {
    $s = $shell.CreateShortcut($pintasan[$nama])
    $s.TargetPath = $exe
    $s.WorkingDirectory = $tujuan
    $s.IconLocation = "$ikon,0"
    $s.WindowStyle = 7
    if ($nama -eq 'Otomatis') { $s.Arguments = '-latar' }
    $s.Save()
}
Write-Host 'Selesai. Klik ikon Router Rumah di Desktop untuk membukanya.'
Write-Host 'Program juga menyala otomatis setiap kali kamu masuk ke Windows.'
