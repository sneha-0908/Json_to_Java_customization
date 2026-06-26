@echo off
setlocal

cd /d "%~dp0.."

ollama create json-java-coder-abc-1 -f Modelfile

endlocal
