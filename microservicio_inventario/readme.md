# 📦 Sistema de Gestión de Inventarios - UDFJC

Sistema de gestión de inventarios para la Oficina de Extensión de la Universidad Distrital Francisco José de Caldas.

## 🚀 Características

- ✅ Gestión completa de inventario (22 campos)
- ✅ Sistema de préstamos de equipos
- ✅ Registro de nuevos equipos
- ✅ Búsqueda y filtros avanzados
- ✅ Dashboard con estadísticas
- ✅ Edición de registros existentes
- ✅ Alertas de préstamos vencidos

## 🛠️ Stack Tecnológico

### Backend
- **FastAPI** - Framework web moderno y rápido
- **SQLAlchemy** - ORM para Python
- **PostgreSQL** - Base de datos relacional
- **Pydantic** - Validación de datos

### Frontend
- **React** - Librería de UI
- **Vite** - Build tool y dev server
- **TailwindCSS** - Framework CSS
- **Axios** - Cliente HTTP

### Infraestructura
- **Docker & Docker Compose** - Containerización

## 📋 Prerrequisitos

Antes de comenzar, asegúrate de tener instalado:

- [Docker](https://docs.docker.com/get-docker/) (versión 20.10 o superior)
- [Docker Compose](https://docs.docker.com/compose/install/) (versión 2.0 o superior)

## 🚀 Instalación y Ejecución

### 1. Clonar el repositorio

```bash
git clone <url-del-repositorio>
cd inventario-idexud
```

### 2. Configurar variables de entorno (Opcional)

```bash
cp .env.example .env
```

Las variables por defecto funcionan correctamente para desarrollo local.

### 3. Iniciar el proyecto

```bash
docker-compose up --build
```

Este comando:
- Construye las imágenes de Docker
- Inicia la base de datos PostgreSQL
- Inicia el backend FastAPI
- Inicia el frontend React
- Carga datos de ejemplo automáticamente

### 4. Acceder a la aplicación

Una vez que todos los servicios estén corriendo:

- **Frontend**: http://localhost:5173
- **Backend API**: http://localhost:8000
- **Documentación API**: http://localhost:8000/docs
- **Base de datos**: localhost:5432

## 📁 Estructura del Proyecto

```
inventario-idexud/
├── backend/                 # API FastAPI
│   ├── Dockerfile
│   ├── requirements.txt
│   ├── main.py            # (Fase 2)
│   ├── database.py        # (Fase 2)
│   ├── models.py          # (Fase 2)
│   └── schemas.py         # (Fase 2)
├── frontend/               # Aplicación React
│   ├── Dockerfile
│   ├── package.json       # (Fase 3)
│   ├── vite.config.js     # (Fase 3)
│   └── src/               # (Fase 3)
├── database/
│   └── init.sql           # Script de inicialización
├── docker-compose.yml      # Orquestación de servicios
├── .env.example           # Variables de entorno de ejemplo
├── .gitignore
└── README.md
```

## 🔧 Comandos Útiles

### Iniciar servicios
```bash
docker-compose up
```

### Iniciar en segundo plano
```bash
docker-compose up -d
```

### Ver logs
```bash
docker-compose logs -f
```

### Ver logs de un servicio específico
```bash
docker-compose logs -f backend
docker-compose logs -f frontend
docker-compose logs -f db
```

### Detener servicios
```bash
docker-compose down
```

### Detener y eliminar volúmenes (limpia la base de datos)
```bash
docker-compose down -v
```

### Reconstruir contenedores
```bash
docker-compose up --build
```

### Acceder al contenedor de base de datos
```bash
docker exec -it inventario-db psql -U admin_inventario -d inventario_db
```

### Reiniciar un servicio específico
```bash
docker-compose restart backend
```

## 📊 Base de Datos

### Tablas Principales

#### inventario
Almacena todos los equipos y bienes de la oficina (22 campos):
- Información de ubicación (sede, dependencia, espacio físico)
- Clasificación (grupo, nivel)
- Identificación (placa única, elemento, tipo, serie)
- Información temporal (fechas de registro, entrada, salida)
- Información del responsable
- Información contable (valores, cuentas)

#### prestamos
Gestiona el préstamo de equipos:
- Relación con inventario
- Datos del prestamista
- Fechas de préstamo y devolución
- Estado (activo, devuelto, vencido)
- Observaciones

### Datos de Ejemplo

El sistema incluye 5 registros de ejemplo que se cargan automáticamente:
- 2 portátiles
- 1 monitor
- 1 mouse (cantidad: 5)
- 1 teclado (cantidad: 3)

## 🐛 Solución de Problemas

### El contenedor de base de datos no inicia
```bash
docker-compose down -v
docker-compose up --build
```

### Error de puertos en uso
Verifica que los puertos 5432, 8000 y 5173 estén libres:
```bash
# En Linux/Mac
lsof -i :5432
lsof -i :8000
lsof -i :5173

# En Windows
netstat -ano | findstr :5432
netstat -ano | findstr :8000
netstat -ano | findstr :5173
```

### Los cambios en el código no se reflejan
El hot-reload está activado, pero si no funciona:
```bash
docker-compose restart backend
# o
docker-compose restart frontend
```

## 📝 Próximos Pasos

### Fase 2: Backend Completo
- [ ] Modelos SQLAlchemy
- [ ] Esquemas Pydantic
- [ ] Endpoints CRUD
- [ ] Sistema de préstamos

### Fase 3: Frontend Completo
- [ ] Componentes React
- [ ] Gestión de estado
- [ ] Interfaz de usuario
- [ ] Integración con API

### Fase 4: Testing y Documentación
- [ ] Tests unitarios
- [ ] Tests de integración
- [ ] Documentación de API
- [ ] Guía de usuario

## 👥 Equipo

Desarrollado para la Oficina de Extensión - Universidad Distrital Francisco José de Caldas

## 📄 Licencia

Este proyecto es de uso interno para la Universidad Distrital Francisco José de Caldas.

---

**¿Necesitas ayuda?** Revisa la documentación de la API en http://localhost:8000/docs