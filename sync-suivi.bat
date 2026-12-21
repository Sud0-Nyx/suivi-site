@echo off
rem A placer a la racine du clone du depot de donnees (suivi-data).
rem Pull les saisies du telephone, puis push les modifs faites sur le PC.
set "LOG=%TEMP%\suivi-sync.log"
cd /d "%~dp0" || exit /b 1
echo === %date% %time% === >> "%LOG%"
git add -A >> "%LOG%" 2>&1
git diff --cached --quiet || git commit -m "PC %date% %time%" >> "%LOG%" 2>&1
git pull --rebase --autostash >> "%LOG%" 2>&1 || (git rebase --abort >> "%LOG%" 2>&1 & exit /b 1)
git push >> "%LOG%" 2>&1
