# Guía Rápida de Despliegue

## 1️⃣ Preparar Backend

```bash
cd sistema-inventario-api

# Inicializar git (si no existe)
git init
git add .
git commit -m "Initial backend commit"

# Crear app en Clever Cloud y conectarla
# (Copiar el comando que proporciona Clever Cloud)
git remote add origin https://git.clever-cloud.com/YOUR_APP_ID.git
git push -u origin master
```

## 2️⃣ Variables de Entorno Backend

En Clever Cloud Dashboard:
- Settings → Environment variables

Agregar:
```
DB_HOST = <tu_mysql_host>
DB_USER = <tu_usuario>
DB_PASS = <tu_contraseña>
DB_NAME = <tu_base_datos>
JWT_SECRET = MiClaveSecreta123
NODE_ENV = production
PORT = 3000
```

## 3️⃣ Preparar Frontend

```bash
cd ../sistema-frontend

# Inicializar git
git init
git add .
git commit -m "Initial frontend commit"

# Actualizar src/services/api.js con URL del backend
# baseURL: 'https://tu-backend-produccion.cleverapps.io/api'

git remote add origin https://git.clever-cloud.com/YOUR_FRONTEND_ID.git
git push -u origin master
```

## 4️⃣ Despliegue Automático

Cada vez que hagas:
```bash
git push origin master
```

Se desplegará automáticamente en Clever Cloud ✨

---

## ✅ Validar Despliegue

```bash
# Backend
curl https://tu-backend.cleverapps.io/

# Deberías ver: "API del Sistema de Inventario funcionando correctamente 🚀"
```

Luego abre en navegador:
```
https://tu-frontend.cleverapps.io/login
```

¡Listo! 🚀
