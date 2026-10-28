@echo off
rem Lets you run "export-portfolio" without changing PowerShell's script execution policy.
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0export-portfolio.ps1" %*
