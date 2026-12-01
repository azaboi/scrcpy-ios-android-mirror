@echo off
title Android Scrcpy
cd /d "%~dp0android"
scrcpy.exe --pause-on-exit=if-error %*
