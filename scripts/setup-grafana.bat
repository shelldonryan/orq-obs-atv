@echo off
echo Configurando Grafana automaticamente...

echo.
echo 1. Aguardando Grafana ficar disponivel...
:check_grafana
curl -s -o nul -w "%%{http_code}" http://localhost:3000/api/health
if %errorlevel% neq 0 (
    echo Grafana ainda nao esta pronto, aguardando...
    timeout 5
    goto :check_grafana
)
echo Grafana esta respondendo

echo.
echo 2. Configurando datasource do Prometheus...
powershell -ExecutionPolicy Bypass -File "%~dp0..\grafana\scripts\grafana-datasource.ps1"

echo.
echo 3. Importando dashboard padrao...
powershell -ExecutionPolicy Bypass -File "%~dp0..\grafana\scripts\grafana-dashboard.ps1"


echo.
echo 4. Configuracao do Grafana concluida!
echo.
echo Acesse: http://localhost:3000
echo Usuario: admin
echo Senha: admin
echo.