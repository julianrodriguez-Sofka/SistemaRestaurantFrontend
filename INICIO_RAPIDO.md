# 🚀 Guía de Inicio Rápido - Sistema de Pedidos

Esta guía te ayudará a levantar todo el sistema completo (Backend + Frontend) en minutos.

## 📋 Prerrequisitos

- ✅ Docker Desktop instalado y corriendo
- ✅ Git instalado
- ✅ PowerShell (Windows) o Bash (Linux/Mac)

## 🎯 Paso a Paso

### 1️⃣ Iniciar el Backend

```powershell
# Navegar al directorio del backend
cd Backend-SistemaPedidos

# Ejecutar el script de inicio
.\start.ps1

# O manualmente con Docker Compose
docker-compose up --build -d
```

**Servicios disponibles:**
- ✅ API Gateway: http://localhost:3000
- ✅ Admin Service: http://localhost:4001/api
- ✅ Python MS: http://localhost:8000
- ✅ Node MS: http://localhost:3002
- ✅ WebSocket: ws://localhost:4000
- ✅ RabbitMQ: http://localhost:15672 (guest/guest)
- ✅ MongoDB: mongodb://localhost:27017

**Verificar que todo está corriendo:**
```powershell
docker-compose ps
```

Todos los servicios deben mostrar status "Up" y "healthy".

### 2️⃣ Crear Usuario Administrador

```powershell
# Acceder al contenedor admin-service
docker exec -it admin-service sh

# Ejecutar el script de creación de admin
npm run create-admin

# Seguir las instrucciones para crear usuario y contraseña
# Ejemplo: admin / Admin123!

# Salir del contenedor
exit
```

### 3️⃣ Iniciar el Frontend

```powershell
# Navegar al directorio del frontend (desde la raíz)
cd ..\Frontend-SistemaPedidos

# Ejecutar el script de inicio
.\start.ps1

# O manualmente con Docker Compose
docker-compose up --build -d
```

**Aplicaciones disponibles:**
- ✅ Panel Admin: http://localhost:5174
- ✅ Toma de Pedidos: http://localhost:5173

### 4️⃣ Probar el Sistema

#### Panel de Administración
1. Abrir: http://localhost:5174
2. Iniciar sesión con las credenciales creadas
3. Crear categorías (ej: Hamburguesas, Bebidas)
4. Crear productos con precios
5. Crear mesas (ej: Mesa 1, Mesa 2, etc.)

#### Toma de Pedidos (Mesero)
1. Abrir: http://localhost:5173
2. Seleccionar productos
3. Agregar cantidades y notas
4. Seleccionar mesa
5. Enviar pedido

#### Vista de Cocina
1. En la misma app de pedidos, ir a: http://localhost:5173/kitchen
2. Ver pedidos en tiempo real
3. Cambiar estados: Pendiente → En Preparación → Listo

## 🔍 Verificación del Sistema

### Healthchecks

```powershell
# Verificar API Gateway
curl http://localhost:3000/health

# Verificar Admin Service
curl http://localhost:4001/api/health

# Verificar Python MS
curl http://localhost:8000/health

# Ver logs de todos los servicios
docker-compose logs -f
```

### Verificar RabbitMQ

1. Abrir: http://localhost:15672
2. Login: guest / guest
3. Ver cola "orders.new" en la pestaña "Queues"

## 🛑 Detener el Sistema

```powershell
# Detener Frontend
cd Frontend-SistemaPedidos
docker-compose down

# Detener Backend
cd ..\Backend-SistemaPedidos
docker-compose down

# Para limpiar todo (incluyendo datos)
docker-compose down -v
```

## 🔄 Reiniciar el Sistema

```powershell
# Backend
cd Backend-SistemaPedidos
docker-compose restart

# Frontend
cd ..\Frontend-SistemaPedidos
docker-compose restart
```

## 🐛 Problemas Comunes

### ❌ Error: Puerto ya en uso

```powershell
# Ver qué está usando el puerto
netstat -ano | findstr :3000

# Detener el proceso (reemplazar PID)
taskkill /PID [número] /F
```

### ❌ Docker no responde

```powershell
# Reiniciar Docker Desktop
# O desde PowerShell como admin:
Restart-Service docker
```

### ❌ Red no encontrada

```powershell
# Crear la red manualmente
docker network create sistema-pedidos-network

# Reiniciar backend
cd Backend-SistemaPedidos
docker-compose up -d
```

### ❌ Backend no conecta con Frontend

1. Verificar que backend esté corriendo:
```powershell
docker-compose ps
```

2. Verificar la red:
```powershell
docker network inspect sistema-pedidos-network
```

3. Verificar variables de entorno en Frontend:
```powershell
cat .env
```

## 📊 Monitoreo

### Ver Logs en Tiempo Real

```powershell
# Todos los servicios backend
cd Backend-SistemaPedidos
docker-compose logs -f

# Un servicio específico
docker-compose logs -f api-gateway

# Últimas 100 líneas
docker-compose logs --tail=100 node-ms
```

### Ver Métricas

```powershell
# Uso de recursos
docker stats

# Estado de contenedores
docker-compose ps
```

## 🎉 ¡Listo!

Tu sistema de pedidos está completamente funcional. Puedes:

✅ Gestionar productos, categorías y mesas desde el admin
✅ Tomar pedidos desde la app del mesero
✅ Ver pedidos en tiempo real en la cocina
✅ Procesar pedidos con estados y notificaciones WebSocket

## 📚 Más Información

- Ver [Backend README](./Backend-SistemaPedidos/README.md) para más detalles del backend
- Ver [Frontend README](./Frontend-SistemaPedidos/README.md) para más detalles del frontend

## 🆘 Soporte

Si encuentras problemas:

1. Revisa los logs: `docker-compose logs -f`
2. Verifica que todos los servicios estén "healthy"
3. Asegúrate de tener los puertos disponibles
4. Reinicia Docker Desktop si es necesario
