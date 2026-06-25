@echo off
setlocal

cd /d "%~dp0.."

ollama run json-java-coder

endlocal
