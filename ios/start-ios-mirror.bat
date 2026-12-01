@echo off
chcp 65001 >nul
title Scrcpy iOS Screen Mirroring (AirPlay Receiver)
color 0B

echo =====================================================================
echo           SCRCPY iOS SCREEN MIRRORING (AirPlay / LetsView uslubida)
echo =====================================================================
echo.
echo [1] WI-FI ORQALI ULASH (Tavsiya etiladi):
echo    1. iPhone va Kompyuteringiz bitta Wi-Fi tarmog'iga ulangan bo'lsin.
echo    2. iPhone-da yuqori o'ng burchakdan pastga tortib Boshqaruv markazini
echo       (Control Center) oching.
echo    3. 'Ekran oynasi' (Screen Mirroring) ikonkasi (ikkita to'rtburchak)ni bosing.
echo    4. Chiqqan ro'yxatdan 'Scrcpy-iOS (AirPlay)' ni tanlang.
echo.
echo [2] USB KABEL ORQALI ULASH:
echo    1. iPhone-ni kompyuterga USB kabel orqali ulang.
echo    2. iPhone ekranida 'Ushbu kompyuterga ishonilsinmi?' chiqsa, 'Ishonish'ni bosing.
echo    3. iPhone Sozlamalar (Settings) -^> Shaxsiy modem (Personal Hotspot)-ni yoqing.
echo    4. Boshqaruv markazidan 'Ekran oynasi' -^> 'Scrcpy-iOS (AirPlay)' ni tanlang.
echo.
echo =====================================================================
echo  * Server nomi:  Scrcpy-iOS (AirPlay)
echo  * Sifat:        1080p 60 FPS (Hardware Acceleration yoqilgan)
echo  * Ovoz (Audio): Qo'llab-quvvatlanadi
echo =====================================================================
echo.
echo AirPlay qabul qiluvchi oynasi ishga tushirilmoqda...
echo.

cd /d "%~dp0"
start "" "%~dp0airplay-windows.exe"
