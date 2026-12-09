@echo off
cd /d "C:\DATA ANALYST\POWER BI"
git add .
git commit -m "Auto update %date% %time%"
git push
pause