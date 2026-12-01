@echo off
title Detector SHA-256
cd /d "%~dp0"
java -jar DetectorSHA256.jar
if errorlevel 1 pause
