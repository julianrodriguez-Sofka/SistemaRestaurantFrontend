# Frontend - Sistema de Pedidos de Restaurante

## 📋 Descripción

Este repositorio contiene las aplicaciones frontend del sistema de gestión de pedidos para restaurante.

## 🖥️ Aplicaciones

### 1. Admin Frontend (Port 5174)

**Panel de Administración**

- Framework: React + TypeScript + Vite
- Styling: Tailwind CSS
- Funcionalidades:
  - Autenticación con JWT
  - Gestión de usuarios (admin)
  - Gestión de productos y categorías
  - Gestión de mesas
  - Dashboard administrativo

**Rutas principales:**
- `/login` - Inicio de sesión
- `/dashboard` - Panel principal
- `/users` - Gestión de usuarios
- `/products` - Gestión de productos
- `/categories` - Gestión de categorías
- `/tables` - Gestión de mesas

### 2. Orders Producer Frontend (Port 5173)

**Aplicación de Toma de Pedidos (Mesero)**

- Framework: React + TypeScript + Vite
- Styling: Tailwind CSS + Shadcn UI
- Funcionalidades:
  - Selección de productos por categorías
  - Carrito de compras con cantidades
  - Notas especiales por producto
  - Asignación de mesa
  - Vista de cocina en tiempo real (WebSocket)
  - Gestión de estados de pedidos

**Vistas principales:**
- `/` - Página principal (toma de pedidos)
- `/kitchen` - Vista de cocina en tiempo real

## 🚀 Inicio Rápido

### Prerrequisitos

- **Backend corriendo**: Este frontend requiere que el backend esté levantado y accesible
- Docker y Docker Compose instalados (para ejecución con Docker)
- Node.js 18+ y npm (para desarrollo local)
- Puertos disponibles: 5173, 5174

### Opción 1: Ejecución con Docker (Recomendado)

#### Con Backend en la misma máquina

1. **Asegúrate de que el backend está corriendo**
```bash
# En el directorio Backend-SistemaPedidos
docker-compose up -d
```

2. **Clonar y configurar el frontend**
```bash
git clone <repository-url>
cd Frontend-SistemaPedidos
```

3. **Configurar variables de entorno**
```bash
# Copiar archivo de ejemplo
cp .env.example .env

# El .env por defecto apunta a localhost (desarrollo)
# No necesitas cambiar nada si el backend está en tu máquina
```

4. **Levantar los frontends**
```bash
docker-compose up --build
```

#### Con Backend en servidor remoto

1. **Editar el archivo .env**
```env
VITE_ADMIN_API_URL=https://api.tu-dominio.com/admin/api
VITE_API_GATEWAY_URL=https://api.tu-dominio.com
VITE_WS_URL=wss://api.tu-dominio.com/ws
```

2. **Si el backend está en otro host, editar docker-compose.yml**

Comentar la sección de network:
```yaml
# networks:
#   sistema-pedidos-network:
#     external: true
#     name: sistema-pedidos-network
```

3. **Levantar los frontends**
```bash
docker-compose up --build
```

### Opción 2: Desarrollo Local (sin Docker)

#### Admin Frontend

```bash
cd admin-frontend
npm install

# Crear archivo .env local
echo "VITE_ADMIN_API_URL=http://localhost:4001/api" > .env

# Iniciar en modo desarrollo
npm run dev
```

#### Orders Producer Frontend

```bash
cd orders-producer-frontend
npm install

# Crear archivo .env local
cat > .env << EOF
VITE_ADMIN_API_URL=http://localhost:4001/api
VITE_API_GATEWAY_URL=http://localhost:3000
VITE_WS_URL=ws://localhost:4000
EOF

# Iniciar en modo desarrollo
npm run dev
```

## 🌐 Aplicaciones Disponibles

Una vez levantados:

- **Panel de Administración**: http://localhost:5174
- **Toma de Pedidos**: http://localhost:5173

### Credenciales de prueba (Admin)

Primero debes crear un usuario admin en el backend:

```bash
# Acceder al contenedor del backend
docker exec -it admin-service sh

# Ejecutar script de creación
npm run create-admin
```

## 📝 Scripts Útiles

### Usando Docker

```bash
# Detener todos los servicios
docker-compose down

# Ver logs
docker-compose logs -f

# Reconstruir un servicio
docker-compose up --build [admin-frontend|orders-frontend]

# Entrar a un contenedor
docker exec -it [admin-frontend|orders-frontend] sh
```

### Desarrollo Local

```bash
# En cada carpeta de frontend

# Instalar dependencias
npm install

# Desarrollo
npm run dev

# Build de producción
npm run build

# Preview del build
npm run preview

# Linting
npm run lint

# Type checking
npm run type-check
```

## 🔧 Configuración

### Variables de Entorno

Las aplicaciones frontend usan Vite y variables con prefijo `VITE_`:

#### Admin Frontend
- `VITE_ADMIN_API_URL`: URL del servicio de administración

#### Orders Producer Frontend
- `VITE_ADMIN_API_URL`: URL del servicio de administración
- `VITE_API_GATEWAY_URL`: URL del API Gateway
- `VITE_WS_URL`: URL del WebSocket para cocina

### CORS y Proxy

En desarrollo, si encuentras problemas de CORS, puedes usar el proxy de Vite configurado en `vite.config.ts`.

## 🎨 Tecnologías Utilizadas

- **React 18**: Librería UI
- **TypeScript**: Tipado estático
- **Vite**: Build tool y dev server
- **Tailwind CSS**: Framework CSS utility-first
- **Shadcn UI**: Componentes reutilizables (orders-frontend)
- **React Router**: Navegación
- **Axios**: Cliente HTTP
- **WebSocket**: Comunicación en tiempo real

## 📱 Características Principales

### Admin Frontend

✅ Autenticación JWT con refresh tokens
✅ Dashboard con estadísticas
✅ CRUD completo de productos, categorías y mesas
✅ Gestión de usuarios y roles
✅ Diseño responsive
✅ Validación de formularios

### Orders Frontend

✅ Catálogo de productos con categorías
✅ Carrito de compras interactivo
✅ Notas especiales por producto
✅ Selección de mesa
✅ Vista de cocina en tiempo real
✅ Actualización de estados de pedidos
✅ Notificaciones WebSocket
✅ Diseño optimizado para tablets

## 🚢 Despliegue en Producción

### Build de Producción

```bash
# Admin Frontend
cd admin-frontend
npm run build
# Salida en: dist/

# Orders Frontend
cd orders-producer-frontend
npm run build
# Salida en: dist/
```

### Usando Docker

```bash
# Build de imágenes
docker-compose build

# Push a registry (ejemplo)
docker tag admin-frontend:latest registry.tu-dominio.com/admin-frontend:latest
docker push registry.tu-dominio.com/admin-frontend:latest

docker tag orders-frontend:latest registry.tu-dominio.com/orders-frontend:latest
docker push registry.tu-dominio.com/orders-frontend:latest
```

### Configuración de Producción

1. **Actualizar variables de entorno** con URLs de producción
2. **Configurar HTTPS** usando reverse proxy (nginx, traefik)
3. **Configurar WebSocket** para usar WSS (WebSocket Secure)
4. **Optimizar assets**: Comprimir imágenes, usar CDN
5. **Habilitar caché** del navegador

### Ejemplo nginx

```nginx
# Admin Frontend
server {
    listen 80;
    server_name admin.tu-dominio.com;
    
    location / {
        proxy_pass http://localhost:5174;
        proxy_set_header Host $host;
        proxy_set_header X-Real-IP $remote_addr;
    }
}

# Orders Frontend
server {
    listen 80;
    server_name orders.tu-dominio.com;
    
    location / {
        proxy_pass http://localhost:5173;
        proxy_set_header Host $host;
        proxy_set_header X-Real-IP $remote_addr;
    }
    
    # WebSocket
    location /ws {
        proxy_pass http://localhost:4000;
        proxy_http_version 1.1;
        proxy_set_header Upgrade $http_upgrade;
        proxy_set_header Connection "upgrade";
    }
}
```

## 🐛 Troubleshooting

### No se conecta al backend

1. Verifica que el backend esté corriendo
2. Revisa las URLs en el archivo `.env`
3. Verifica configuración de CORS en el backend
4. Revisa la consola del navegador para errores

### WebSocket no conecta

1. Verifica que el servicio Node MS esté corriendo (port 4000)
2. Asegúrate de usar `ws://` en desarrollo y `wss://` en producción
3. Revisa el firewall y configuración de proxy

### Error de red en Docker

1. Asegúrate de que la red `sistema-pedidos-network` existe:
```bash
docker network ls
docker network inspect sistema-pedidos-network
```

2. Si el backend está en otro host, comenta la sección network en docker-compose.yml

### Build falla

1. Limpia node_modules y reinstala:
```bash
rm -rf node_modules package-lock.json
npm install
```

2. Verifica versión de Node (debe ser 18+)
```bash
node --version
```

## 📚 Estructura del Proyecto

```
Frontend-SistemaPedidos/
├── admin-frontend/
│   ├── src/
│   │   ├── components/    # Componentes reutilizables
│   │   ├── pages/         # Páginas/vistas
│   │   ├── services/      # APIs y servicios
│   │   ├── types/         # Tipos TypeScript
│   │   └── App.tsx        # Componente raíz
│   ├── public/            # Assets estáticos
│   ├── Dockerfile
│   └── package.json
│
├── orders-producer-frontend/
│   ├── src/
│   │   ├── components/    # Componentes UI
│   │   ├── lib/           # Utilidades
│   │   ├── hooks/         # Custom hooks
│   │   └── App.tsx
│   ├── public/            # Assets estáticos
│   ├── Dockerfile
│   └── package.json
│
├── docker-compose.yml     # Orquestación de frontends
├── .env.example          # Ejemplo de variables de entorno
└── README.md            # Este archivo
```

## 🤝 Integración con Backend

Este frontend está diseñado para trabajar con el repositorio Backend separado. Asegúrate de:

1. ✅ Tener el backend corriendo primero
2. ✅ Configurar las URLs correctas en `.env`
3. ✅ Backend y Frontend en la misma red Docker (desarrollo local)
4. ✅ Configurar CORS en el backend para permitir el origen del frontend

## 🤝 Contribución

1. Fork el proyecto
2. Crea una rama para tu feature (`git checkout -b feature/AmazingFeature`)
3. Commit tus cambios (`git commit -m 'Add some AmazingFeature'`)
4. Push a la rama (`git push origin feature/AmazingFeature`)
5. Abre un Pull Request

## 📄 Licencia

Este proyecto es privado y confidencial.

## 👥 Equipo

Desarrollado por el equipo de desarrollo de Sistema de Pedidos.
