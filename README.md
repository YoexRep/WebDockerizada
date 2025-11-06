# Web Dockerizada

Aplicación web modular dockerizada que implementa una arquitectura de microservicios, incluyendo frontend, backend API y base de datos PostgreSQL con interfaz de administración pgAdmin.

## 🚀 Tecnologías

- **Frontend**: Next.js
- **Backend**: Node.js API
- **Base de datos**: PostgreSQL
- **Administración BD**: pgAdmin 4
- **Contenedores**: Docker y Docker Compose
- **Gestión de secretos**: AWS Secrets Manager (opcional)

## 📋 Prerrequisitos

- Docker y Docker Compose
- Node.js (para desarrollo local)
- Git
- AWS CLI (opcional, solo si usas AWS Secrets Manager)

## 🔧 Instalación

1. Clonar el repositorio:

```bash
git clone https://github.com/tu-usuario/WebDockerizada.git
cd WebDockerizada
```

2. Configurar variables de entorno:

**Opción A - Usando archivo .env (método simple)**:

- Copia el archivo `.env.example` a `.env`:

```bash
cp .env.example .env
```

- Edita el archivo `.env` con tus valores:

```properties
FRONT_PORT=80
API_PORT=4000
DB_HOST=container_db_postgres
DB_HOST_PORT=5433
DB_PORT=5432
DB_USER=postgres
DB_PASSWORD=tu_password_seguro
DB_NAME=bd_saludos
PGADMIN_HOST_PORT=5050
PGADMIN_CONTAINER_PORT=80
```

**Opción B - Usando AWS Secrets Manager (recomendado para producción)**:

```bash
# Configura tus credenciales AWS
aws configure

# Da permisos de ejecución a los scripts
chmod +x scripts/upload-secrets.sh scripts/get-secrets.sh docker-compose-with-secrets.sh

# Sube tus secretos a AWS (solo necesitas hacerlo una vez)
./scripts/upload-secrets.sh
```

## 🚀 Ejecución

**Usando archivo .env local**:

```bash
docker compose up -d
```

**Usando AWS Secrets Manager**:

```bash
./docker-compose-with-secrets.sh up -d
```

## 📦 Estructura del Proyecto

```
WebDockerizada/
├── apidock/           # Servicio de API Backend
├── dbdock/            # Configuración PostgreSQL
├── frontdock/         # Aplicación Next.js Frontend
├── scripts/           # Scripts de gestión de secretos
├── docker-compose.yml # Configuración principal
└── .env              # Variables de entorno (no subir a git)
```

## 🌐 Acceso a los Servicios

Después de la ejecución, los servicios estarán disponibles en:

- **Frontend**: http://localhost:80
- **API**: http://localhost:4000
- **pgAdmin**: http://localhost:5050
  - Email por defecto: admin@gmail.com
  - Password por defecto: admin

## 🔐 Gestión de Secretos

### Método Simple (.env)

- Crear archivo `.env` en el directorio raíz
- No subir nunca el `.env` a git
- Mantener `.env.example` con valores de ejemplo

### Método Seguro (AWS Secrets Manager)

1. Configura AWS CLI con las credenciales apropiadas
2. Usa los scripts proporcionados:
   - `upload-secrets.sh`: Sube secretos a AWS
   - `get-secrets.sh`: Obtiene secretos de AWS
   - `docker-compose-with-secrets.sh`: Wrapper para docker compose

## 🤝 Contribuir

1. Fork el proyecto
2. Crea tu rama de características
3. Commit tus cambios
4. Push a la rama
5. Abre un Pull Request

## 📝 Notas Importantes

- Nunca subas el archivo `.env` a git
- En producción, considera usar AWS Secrets Manager u otra solución de gestión de secretos
- Los puertos pueden ser modificados en el archivo `.env`
- Asegúrate de que los puertos especificados no estén en uso

## 📄 Licencia

Este proyecto está bajo la Licencia MIT - mira el archivo [LICENSE.md](LICENSE.md) para detalles
