@echo off
title CapKTP - Local Preview Server
echo ===================================================
echo   CapKTP - Watermark KTP ke PDF (100%% Offline)
echo ===================================================
echo.
echo Membuka server lokal di: http://localhost:8080
echo Untuk mencoba di HP Android (satu Wi-Fi), buka alamat IP laptop:8080
echo Tekan Ctrl+C untuk menghentikan server.
echo.
start "" "http://localhost:8080"
python -m http.server 8080 --directory www
pause
