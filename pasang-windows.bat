@echo off
rem Klik dua kali untuk memasang. Untuk menghapus: pasang-windows.bat hapus
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0pasang-windows.ps1" %1
pause
