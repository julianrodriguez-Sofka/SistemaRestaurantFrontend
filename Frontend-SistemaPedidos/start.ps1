#!/usr/bin/env pwsh
# Script para iniciar los frontends

Write-Host "🚀 Iniciando Frontend - Sistema de Pedidos..." -ForegroundColor Green
Write-Host ""

# Verificar que Docker esté corriendo
Write-Host "Verificando Docker..." -ForegroundColor Yellow
$dockerRunning = docker info 2>&1
if ($LASTEXITCODE -ne 0) {
    Write-Host "❌ Error: Docker no está corriendo. Por favor inicia Docker Desktop." -ForegroundColor Red
    exit 1
}
Write-Host "✅ Docker está corriendo" -ForegroundColor Green
Write-Host ""

# Verificar si existe .env
if (-not (Test-Path ".env")) {
    Write-Host "⚠️  Archivo .env no encontrado. Creando desde .env.example..." -ForegroundColor Yellow
    Copy-Item ".env.example" ".env"
    Write-Host "✅ Archivo .env creado." -ForegroundColor Green
    Write-Host "   📝 Por defecto apunta a localhost. Si el backend está en otro servidor," -ForegroundColor Cyan
    Write-Host "   edita el archivo .env con las URLs correctas." -ForegroundColor Cyan
    Write-Host ""
}

# Verificar si la red del backend existe (si están en la misma máquina)
Write-Host "Verificando red del backend..." -ForegroundColor Yellow
$networkExists = docker network ls --filter name=sistema-pedidos-network --format "{{.Name}}" 2>&1
if ($networkExists -eq "sistema-pedidos-network") {
    Write-Host "✅ Red del backend encontrada. Los frontends se conectarán al backend." -ForegroundColor Green
} else {
    Write-Host "⚠️  Red del backend no encontrada." -ForegroundColor Yellow
    Write-Host "   Si el backend está en esta máquina, inícialo primero:" -ForegroundColor Cyan
    Write-Host "   cd ../Backend-SistemaPedidos && docker-compose up -d" -ForegroundColor White
    Write-Host ""
    Write-Host "   Si el backend está en otro servidor, edita docker-compose.yml" -ForegroundColor Cyan
    Write-Host "   y comenta la sección 'networks'." -ForegroundColor Cyan
    Write-Host ""
    $continue = Read-Host "¿Continuar de todos modos? (s/n)"
    if ($continue -ne "s" -and $continue -ne "S") {
        exit 0
    }
}
Write-Host ""

# Detener contenedores previos si existen
Write-Host "Deteniendo contenedores previos..." -ForegroundColor Yellow
docker-compose down 2>$null
Write-Host ""

# Levantar servicios
Write-Host "🐳 Levantando frontends con Docker Compose..." -ForegroundColor Cyan
docker-compose up --build -d

if ($LASTEXITCODE -eq 0) {
    Write-Host ""
    Write-Host "✅ Frontends iniciados correctamente!" -ForegroundColor Green
    Write-Host ""
    Write-Host "📱 Aplicaciones disponibles:" -ForegroundColor Cyan
    Write-Host "  - Panel de Administración:  http://localhost:5174" -ForegroundColor White
    Write-Host "  - Toma de Pedidos (Mesero): http://localhost:5173" -ForegroundColor White
    Write-Host ""
    Write-Host "🔗 Asegúrate de que el backend esté corriendo:" -ForegroundColor Yellow
    Write-Host "  - API Gateway:    http://localhost:3000" -ForegroundColor White
    Write-Host "  - Admin Service:  http://localhost:4001/api" -ForegroundColor White
    Write-Host "  - WebSocket:      ws://localhost:4000" -ForegroundColor White
    Write-Host ""
    Write-Host "📝 Ver logs: docker-compose logs -f [admin-frontend|orders-frontend]" -ForegroundColor Yellow
    Write-Host "🛑 Detener:  docker-compose down" -ForegroundColor Yellow
    Write-Host ""
} else {
    Write-Host "❌ Error al levantar los frontends" -ForegroundColor Red
    exit 1
}
