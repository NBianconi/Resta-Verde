@echo off
title Tieni verde - chiudi questa finestra per fermarlo
echo Teams resta verde finche' questa finestra e' aperta.
echo Per fermarlo: chiudi la finestra (o Ctrl+C).
powershell -NoProfile -Command "$w = New-Object -ComObject WScript.Shell; while ($true) { $w.SendKeys('{F15}'); Start-Sleep -Seconds 240 }"
