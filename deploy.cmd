@echo off
rem Lets you run "deploy" without changing PowerShell's script execution policy.
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0deploy.ps1" %*
