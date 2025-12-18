# 📦 Repositorios del Sistema de Pedidos

Este documento explica cómo están organizados los dos repositorios del sistema.

## 🗂️ Estructura de Repositorios

El sistema ha sido dividido en dos repositorios independientes pero complementarios:

### 1. Backend-SistemaPedidos

**Contiene:** Todos los servicios backend, infraestructura y lógica de negocio

```
Backend-SistemaPedidos/
├── admin-service/           # Servicio de administración (Node.js/TypeScript)
├── api-gateway/             # API Gateway (Express/TypeScript)
├── orders-producer-node/    # Procesamiento de pedidos (Node.js)
├── orders-producer-python/  # Validación de pedidos (FastAPI)
├── e2e-tests/              # Tests end-to-end con Playwright
├── docker-compose.yml      # Orquestación de servicios backend
├── .env.example           # Variables de entorno
└── README.md              # Documentación completa
```

**Servicios incluidos:**
- 🔹 API Gateway (Puerto 3000)
- 🔹 Admin Service (Puerto 4001)
- 🔹 Orders Producer Python (Puerto 8000)
- 🔹 Orders Producer Node (Puertos 3002, 4000)
- 🔹 RabbitMQ (Puertos 5672, 15672)
- 🔹 MongoDB (Puerto 27017)

**Características:**
- ✅ Sistema completo de microservicios
- ✅ Message broker con RabbitMQ
- ✅ Base de datos MongoDB
- ✅ WebSocket para tiempo real
- ✅ Tests E2E incluidos
- ✅ Red Docker compartida

### 2. Frontend-SistemaPedidos

**Contiene:** Todas las aplicaciones frontend de usuario

```
Frontend-SistemaPedidos/
├── admin-frontend/          # Panel de administración (React/TypeScript)
├── orders-producer-frontend/ # App de toma de pedidos (React/TypeScript)
├── docker-compose.yml      # Orquestación de frontends
├── .env.example           # Variables de entorno
└── README.md              # Documentación completa
```

**Aplicaciones incluidas:**
- 🔸 Admin Frontend (Puerto 5174) - Panel administrativo
- 🔸 Orders Frontend (Puerto 5173) - Toma de pedidos y cocina

**Características:**
- ✅ React + TypeScript + Vite
- ✅ Tailwind CSS + Shadcn UI
- ✅ Autenticación JWT
- ✅ WebSocket para tiempo real
- ✅ Responsive design
- ✅ Se conecta al backend vía red Docker o URLs

## 🔗 Comunicación entre Repositorios

### Opción 1: Misma Máquina (Desarrollo Local)

**Backend y Frontend en la misma máquina usando red Docker:**

```
┌─────────────────────────────────────────────┐
│        Docker Network                        │
│     (sistema-pedidos-network)               │
│                                             │
│  ┌─────────────┐      ┌──────────────┐    │
│  │   Backend   │◄────►│   Frontend   │    │
│  │  Services   │      │     Apps     │    │
│  └─────────────┘      └──────────────┘    │
└─────────────────────────────────────────────┘
```

**Configuración:**

Backend: No requiere cambios
```yaml
# docker-compose.yml
networks:
  sistema-pedidos-network:
    driver: bridge
```

Frontend: Usa la red del backend
```yaml
# docker-compose.yml
networks:
  sistema-pedidos-network:
    external: true  # Se conecta a la red existente
```

```env
# .env
VITE_ADMIN_API_URL=http://localhost:4001/api
VITE_API_GATEWAY_URL=http://localhost:3000
VITE_WS_URL=ws://localhost:4000
```

### Opción 2: Servidores Separados (Producción)

**Backend y Frontend en diferentes máquinas/servidores:**

```
┌──────────────┐          ┌──────────────┐
│   Backend    │          │   Frontend   │
│   Server     │◄────────►│    Server    │
│ (API Host)   │   HTTP   │  (Web Host)  │
└──────────────┘          └──────────────┘
      ↑
      │ CORS + Headers
      ↓
  Usuarios
```

**Configuración:**

Backend: Configurar CORS para permitir origen del frontend
```javascript
// En cada servicio, permitir origen del frontend
const corsOptions = {
  origin: ['https://frontend.tu-dominio.com'],
  credentials: true
};
```

Frontend: Apuntar a URLs públicas del backend
```yaml
# docker-compose.yml - Comentar/eliminar sección networks
# networks:
#   sistema-pedidos-network:
#     external: true
```

```env
# .env
VITE_ADMIN_API_URL=https://api.tu-dominio.com/admin/api
VITE_API_GATEWAY_URL=https://api.tu-dominio.com
VITE_WS_URL=wss://api.tu-dominio.com/ws
```

## 🚀 Escenarios de Uso

### Desarrollo Local (1 Desarrollador)

```bash
# Iniciar backend
cd Backend-SistemaPedidos
docker-compose up -d

# Iniciar frontend
cd ../Frontend-SistemaPedidos
docker-compose up -d
```

✅ Ambos en Docker
✅ Red compartida
✅ Fácil de resetear

### Desarrollo con Hot Reload

```bash
# Backend en Docker
cd Backend-SistemaPedidos
docker-compose up -d

# Frontend en local (desarrollo)
cd ../Frontend-SistemaPedidos/admin-frontend
npm install
npm run dev

cd ../orders-producer-frontend
npm install
npm run dev
```

✅ Backend estable en Docker
✅ Frontend con hot reload
✅ Más rápido para desarrollo UI

### Testing Completo

```bash
# Todo el sistema corriendo
cd Backend-SistemaPedidos
docker-compose up -d

cd ../Frontend-SistemaPedidos
docker-compose up -d

# Ejecutar tests E2E
cd ../Backend-SistemaPedidos/e2e-tests
npm test
```

✅ Sistema completo activo
✅ Tests automatizados
✅ CI/CD ready

### Producción (Servidores Separados)

**Servidor Backend:**
```bash
cd Backend-SistemaPedidos
# Configurar .env para producción
docker-compose -f docker-compose.prod.yml up -d
```

**Servidor Frontend:**
```bash
cd Frontend-SistemaPedidos
# Actualizar .env con URLs de backend
docker-compose -f docker-compose.prod.yml up -d
```

**Reverse Proxy (Nginx/Traefik):**
```nginx
# Backend
upstream backend {
    server backend-host:3000;
}

# Frontend
upstream frontend {
    server frontend-host:5173;
}

server {
    listen 443 ssl;
    server_name tu-dominio.com;
    
    location /api/ {
        proxy_pass http://backend;
    }
    
    location / {
        proxy_pass http://frontend;
    }
}
```

## 🔐 Seguridad

### Variables Secretas

**Backend (.env):**
- `JWT_SECRET` - Cambiar en producción
- `MONGO_URI` - Usuario y contraseña de DB
- `RABBITMQ_DEFAULT_USER/PASS` - Credenciales RabbitMQ

**Frontend (.env):**
- Solo URLs públicas, no secretos

### CORS

Configurar CORS en backend para permitir solo el origen del frontend:

```javascript
cors({
  origin: process.env.FRONTEND_URL || 'http://localhost:5173',
  credentials: true
})
```

## 📊 Comparación

| Aspecto | Mismo Repo | Repos Separados (Actual) |
|---------|-----------|-------------------------|
| Despliegue | Monolítico | Independiente ✅ |
| Escalabilidad | Limitada | Alta ✅ |
| CI/CD | Un pipeline | Pipelines separados ✅ |
| Equipos | Compartido | Frontend/Backend dedicados ✅ |
| Versionado | Único | Independiente ✅ |
| Complejidad Setup | Baja | Media |
| Producción | Básica | Profesional ✅ |

## 🎯 Beneficios de la Separación

### Para el Backend
- ✅ Deploy independiente de cambios de UI
- ✅ Puede servir múltiples frontends
- ✅ Tests sin dependencias de frontend
- ✅ Escalado horizontal más fácil

### Para el Frontend
- ✅ Deploy sin reconstruir backend
- ✅ Múltiples versiones del frontend
- ✅ CDN para assets estáticos
- ✅ Desarrollo UI más ágil

### Para el Equipo
- ✅ Equipos especializados
- ✅ Ciclos de release independientes
- ✅ CI/CD optimizado por área
- ✅ Mejor gestión de dependencias

## 📋 Checklist de Setup

### Backend
- [ ] Clonar repositorio Backend
- [ ] Copiar `.env.example` a `.env`
- [ ] Configurar variables de entorno
- [ ] `docker-compose up -d`
- [ ] Crear usuario admin
- [ ] Verificar healthchecks

### Frontend
- [ ] Clonar repositorio Frontend
- [ ] Copiar `.env.example` a `.env`
- [ ] Configurar URLs del backend
- [ ] `docker-compose up -d`
- [ ] Verificar conexión a backend
- [ ] Probar login en admin

### Integración
- [ ] Verificar red Docker (desarrollo)
- [ ] Verificar CORS (producción)
- [ ] Probar flujo completo de pedido
- [ ] Verificar WebSocket
- [ ] Ejecutar tests E2E

## 🆘 Preguntas Frecuentes

**Q: ¿Puedo tener solo el backend?**
A: Sí, el backend es completamente funcional y puede servir APIs para cualquier cliente.

**Q: ¿El frontend puede trabajar con otro backend?**
A: Sí, solo configura las URLs en `.env` del frontend.

**Q: ¿Necesito tener ambos repositorios?**
A: Para desarrollo full-stack sí. Para solo backend o solo frontend, no.

**Q: ¿Cómo actualizo cuando hay cambios?**
A: Cada repo tiene su propio git. Haz `git pull` en cada uno independientemente.

**Q: ¿Los tests E2E dónde van?**
A: Están en el backend porque necesitan el sistema completo corriendo.

## 📚 Documentación Adicional

- [Backend README](./Backend-SistemaPedidos/README.md)
- [Frontend README](./Frontend-SistemaPedidos/README.md)
- [Guía de Inicio Rápido](./INICIO_RAPIDO.md)
