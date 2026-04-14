# 🚀 Guía Completa de Despliegue en Clever Cloud

## 📋 Índice
1. [Preparar el Proyecto](#preparar-el-proyecto)
2. [Desplegar Backend](#desplegar-backend)
3. [Desplegar Frontend](#desplegar-frontend)
4. [Configurar Variables de Entorno](#configurar-variables-de-entorno)
5. [Verificar el Despliegue](#verificar-el-despliegue)

---

## 🔧 Preparar el Proyecto

### Paso 1: Inicializar Git

En la **carpeta del backend** (`sistema-inventario-api`):

```bash
# Si no tiene git inicializado
git init
git add .
git commit -m "Initial commit - Sistema ERP Backend"

# Configurar remote de Clever Cloud (lo haremos después)
```

En la **carpeta del frontend** (`sistema-frontend`):

```bash
cd ../sistema-frontend
git init
git add .
git commit -m "Initial commit - Sistema ERP Frontend"
```

---

## 🔌 Desplegar Backend (Node.js/Express)

### Opción A: Desde Clever Cloud Panel

#### 1. Crear Aplicación Node.js en Clever Cloud

```
1. Accede a https://console.clever-cloud.com/
2. Click en "Create" → "New Application"
3. Selecciona "Node.js"
4. Selecciona la rama "master"
5. Click en "Create your Application"
```

#### 2. Conectar tu Repositorio Git

```bash
# En terminal, dentro de sistema-inventario-api
# Copiar el comando que te muestra Clever Cloud, será similar a:

git remote add origin https://git.clever-cloud.com/YOUR_APP_ID.git
git push -u origin master

# El deploy comenzará automáticamente
```

#### 3. Crear archivo `clevercloud/nodejs.json`

Crea esta estructura en tu backend:

```
sistema-inventario-api/
├── clevercloud/
│   └── nodejs.json
├── src/
└── package.json
```

**Contenido del archivo `clevercloud/nodejs.json`:**

```json
{
  "build": "npm install",
  "deploy": "npm start"
}
```

#### 4. Variables de Entorno en Clever Cloud

En el panel de Clever Cloud:
1. Ve a tu aplicación → **Settings** → **Environment variables**
2. Agrega las siguientes variables:

```
DATABASE_HOST = tu_host_mysql
DATABASE_USER = tu_usuario
DATABASE_PASS = tu_contraseña
DATABASE_NAME = tu_base_datos
JWT_SECRET = MiClaveSuperSecretaParaLosUsuarios123
NODE_ENV = production
```

#### 5. Realizar Push Deploy

```bash
cd sistema-inventario-api
git add .
git commit -m "Add Clever Cloud configuration"
git push origin master
```

**✅ El backend se desplegará automáticamente en (ejemplo):**
```
https://tu-app-backend-abc123.cleverapps.io
```

---

## 🎨 Desplegar Frontend (Vue.js)

### Opción A: Clever Cloud Static Hosting

#### 1. Crear Archivo `.clevercloud/jar.json` (para frontend)

```json
{
  "build": "npm run build",
  "deployUrl": "/"
}
```

#### 2. Crear aplicación en Clever Cloud

```
1. Accede a https://console.clever-cloud.com/
2. Click en "Create" → "New Application"
3. Selecciona "Static File Hosting"
4. Conecta tu repo de frontend
```

#### 3. Configurar URL del Backend

En `sistema-frontend/src/services/api.js`, actualiza:

```javascript
const API = axios.create({
  baseURL: 'https://tu-app-backend-abc123.cleverapps.io/api',
  timeout: 5000,
});
```

#### 4. Build y Deploy

```bash
cd sistema-frontend
npm run build
git add .
git commit -m "Production build configuration"
git push origin master
```

**✅ El frontend se desplegará en (ejemplo):**
```
https://tu-app-frontend-xyz789.cleverapps.io
```

---

### Opción B: Usar Netlify (alternativa más fácil)

Si prefieres una alternativa más simple:

#### 1. Conectar con Netlify

```bash
# Instalar Netlify CLI
npm install -g netlify-cli

# En la carpeta del frontend
cd sistema-frontend
netlify deploy --prod
```

#### 2. O conectar por GitHub

1. Hacer push a GitHub
2. Acceder a https://netlify.com
3. Conectar tu repo
4. Seleccionar:
   - **Build command**: `npm run build`
   - **Publish directory**: `dist`
5. Agregar variable de entorno:
   ```
   VITE_API_URL=https://tu-app-backend.cleverapps.io/api
   ```

---

## 🌍 Configurar Variables de Entorno

### Backend - Variables en Clever Cloud

En el dashboard de tu app backend:
```
Settings → Environment Variables

DB_HOST = tb8yn932l61j4knig7zsw-mysql.services.clever-cloud.com
DB_USER = u6f7fk0i5bp7luwf
DB_PASS = H9wRFS0XldTlP9hKFvsF
DB_NAME = b8yn932l61j4knig7zsw
JWT_SECRET = MiClaveSuperSecretaParaLosUsuarios123
PORT = 3000
NODE_ENV = production
```

### Frontend - URL del Backend

En `src/services/api.js`:
```javascript
const API = axios.create({
  baseURL: 'https://tu-backend-url.cleverapps.io/api',
  timeout: 5000,
});
```

---

## ✅ Verificar el Despliegue

### 1. Comprobar Backend

```bash
# En terminal
curl https://tu-backend-url.cleverapps.io/

# Deberías ver:
# "API del Sistema de Inventario funcionando correctamente 🚀"
```

### 2. Probar Endpoints

```bash
# Registrar usuario
curl -X POST https://tu-backend-url.cleverapps.io/api/usuarios/registro \
  -H "Content-Type: application/json" \
  -d '{
    "nombre": "Test",
    "email": "test@example.com",
    "contrasena": "test123"
  }'

# Respuesta esperada:
# {"mensaje":"Usuario registrado exitosamente"}
```

### 3. Abrir Frontend

```
https://tu-frontend-url.cleverapps.io/login
```

---

## 🔗 CORS Configuration

Si tienes problemas de CORS, actualiza el backend:

En `src/index.js`:
```javascript
const cors = require('cors');

app.use(cors({
  origin: ['https://tu-frontend-url.cleverapps.io', 'http://localhost:5174'],
  credentials: true
}));
```

Luego haz push:
```bash
git add .
git commit -m "Configure CORS for production"
git push origin master
```

---

## 📱 Stack Completo en Producción

```
┌─────────────────────────────────────────────────────┐
│                    USUARIO                           │
└────────────────┬────────────────────────────────────┘
                 │
        ┌────────▼─────────┐
        │  FRONTEND (Vue)  │
        │ cleverapps.io    │
        │   (Netlify/CC)   │
        └────────┬─────────┘
                 │
        ┌────────▼──────────────┐
        │  BACKEND (Node.js)    │
        │  cleverapps.io        │
        │  (Clever Cloud)       │
        └────────┬──────────────┘
                 │
        ┌────────▼──────────────┐
        │  BD MySQL             │
        │  cleverapps.io        │
        │  (Clever Cloud)       │
        └───────────────────────┘
```

---

## 🆘 Troubleshooting

### Error: "Cannot find module"
```bash
# En el backend, asegurate que package.json tenga todas las dependencias
npm install
git add package.json package-lock.json
git commit -m "Fix dependencies"
git push origin master
```

### Error: "Connection refused BD"
- Verificar credenciales en `.env` en Clever Cloud
- Asegurate que execute el script SQL en la BD

### Error: CORS
- Actualizar `src/index.js` en backend
- Incluir URL del frontend en `corsOptions`

### Error: Frontend no puede conectar a backend
- Verificar URL en `api.js`
- Usar HTTPS en ambas URLs
- Comprobar que el backend está arriba

---

## 📚 Recursos Útiles

- [Clever Cloud Docs](https://www.clever-cloud.com/doc/)
- [Node.js Deployment](https://www.clever-cloud.com/doc/nodejs/)
- [Static Files](https://www.clever-cloud.com/doc/static-files/)
- [MySQL Add-on](https://www.clever-cloud.com/doc/addons/mysql/)

---

## ✨ Resumen de URLs

Después del despliegue tendrás:

```
Backend:   https://xxx-backend-xxx.cleverapps.io
Frontend:  https://xxx-frontend-xxx.cleverapps.io
BD MySQL:  Conectada automáticamente
```

¡**Listo para producción!** 🎉
