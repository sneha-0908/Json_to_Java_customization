@echo off
setlocal

cd /d "%~dp0.."

ollama create json-java-coder-5 -f Modelfile

endlocal
