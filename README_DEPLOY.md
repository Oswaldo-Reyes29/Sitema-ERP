# 📊 Sistema ERP - Guía de Despliegue en Clever Cloud

## 🎯 Descripción General

Sistema ERP completo con:
- ✅ **Backend**: Node.js + Express + MySQL
- ✅ **Frontend**: Vue.js 3 + Vite
- ✅ **Base de Datos**: MySQL en Clever Cloud
- ✅ **Autenticación**: JWT
- ✅ **Módulos**: Usuarios, Productos, Compras, Ventas

---

## 📋 Pasos Rápidos de Despliegue

### 1️⃣ Preparar Backend para Clever Cloud

```bash
# Entrar en carpeta del backend
cd sistema-inventario-api

# Verificar que clevercloud/nodejs.json existe
# (ya está configurado en el proyecto)

# Inicializar git
git init
git add .
git commit -m "Initial commit - Backend Sistema ERP"
```

### 2️⃣ Crear App en Clever Cloud

1. Accede a **https://console.clever-cloud.com/**
2. Click en **"Create"** → **"New Application"**
3. Selecciona **"Node.js"**
4. Conecta tu repositorio GitHub o GitLab
5. Click en **"Create your Application"**

### 3️⃣ Agregar Variables de Entorno

En Clever Cloud Dashboard:
- Ve a tu app → **Settings** → **Environment variables**

Agrega estas variables:

```
DB_HOST=<tu_mysql_host_de_clever_cloud>
DB_USER=<tu_usuario>
DB_PASS=<tu_contraseña>
DB_NAME=<tu_base_datos>
JWT_SECRET=MiClaveSuperSecretaDelSistemaERP123
NODE_ENV=production
PORT=3000
```

📍 **Ejemplo real (reemplazar con tus datos):**
```
DB_HOST=tb8yn932l61j4knig7zsw-mysql.services.clever-cloud.com
DB_USER=u6f7fk0i5bp7luwf
DB_PASS=H9wRFS0XldTlP9hKFvsF
DB_NAME=b8yn932l61j4knig7zsw
JWT_SECRET=MiClaveSecuraDel2025
NODE_ENV=production
PORT=3000
```

### 4️⃣ Hacer Push del Backend

```bash
cd sistema-inventario-api

# Agregar remote (Clever Cloud te proporciona este comando)
git remote add origin https://git.clever-cloud.com/YOUR_APP_ID.git

# Hacer push
git push -u origin master

# ✅ El backend se desplegará automáticamente
# Verifica en https://console.clever-cloud.com/
```

### 5️⃣ Actualizar Frontend con URL del Backend

```bash
cd ../sistema-frontend

# Editar src/services/api.js
# Cambiar baseURL a tu URL de producción
```

**Abrir `src/services/api.js` y cambiar:**

```javascript
// DE:
const API = axios.create({
  baseURL: 'http://localhost:3000/api',
  timeout: 5000,
});

// A:
const API = axios.create({
  baseURL: 'https://tu-backend-produccion.cleverapps.io/api',
  timeout: 5000,
});
```

### 6️⃣ Desplegar Frontend

```bash
# Inicializar git
git init
git add .
git commit -m "Initial commit - Frontend Sistema ERP"

# Crear app Node.js/Static en Clever Cloud
# (Repetir, pero seleccionar Static File Hosting esta vez)

# Agregar remote y push
git remote add origin https://git.clever-cloud.com/YOUR_FRONTEND_ID.git
git push -u origin master
```

### 7️⃣ Verificar Despliegue

```bash
# Probar backend
curl https://tu-backend.cleverapps.io/
# Deberías ver: "API del Sistema de Inventario funcionando correctamente 🚀"

# Abrir frontend en navegador
https://tu-frontend.cleverapps.io/login
```

---

## 🔄 Despliegue Continuo

Cada vez que hagas cambios:

```bash
# Backend
cd sistema-inventario-api
git add .
git commit -m "Descripción del cambio"
git push origin master

# Frontend
cd ../sistema-frontend
git add .
git commit -m "Descripción del cambio"
git push origin master
```

Clever Cloud los desplegará automáticamente ✨

---

## 🌍 URLs Finales

Después del despliegue tendrás:

```
📱 Frontend:  https://xxxx-frontend-xxxx.cleverapps.io
🔌 Backend:   https://xxxx-backend-xxxx.cleverapps.io
🗄️  BD MySQL: Conectada automáticamente
```

---

## 🐛 Troubleshooting

### ❌ Error: "Cannot connect to database"
- Verifica que las credenciales en Clever Cloud sean correctas
- Asegúrate de ejecutar el script SQL (`src/database/schema.sql`) en la BD

### ❌ Error: "CORS error"
- Actualizar `src/index.js` en backend:
  ```javascript
  app.use(cors({
    origin: ['https://tu-frontend.cleverapps.io', 'http://localhost:5174'],
    credentials: true
  }));
  ```

### ❌ Error: "Frontend no puede conectar a backend"
- Verificar que `baseURL` en `src/services/api.js` es HTTPS
- Esperar 2-3 minutos después del deploy
- Comprobar que el backend está en estado "Running"

### ❌ Error: "Build failed"
- Ejecutar localmente: `npm run build`
- Verificar que no hay errores de compilación
- Comprobar que `package.json` tenga todas las dependencias

---

## 📱 Flujo de Usuario

1. **Usuario accede a:** `https://tu-frontend.cleverapps.io/login`
2. **Se registra o inicia sesión**
3. **Frontend API llama a:** `https://tu-backend.cleverapps.io/api/usuarios/login`
4. **Backend valida en BD MySQL**
5. **Retorna JWT al frontend**
6. **Usuario puede usar el sistema**

---

## 📞 Recursos de Ayuda

- [Clever Cloud Documentation](https://www.clever-cloud.com/doc/)
- [Node.js Deployment](https://www.clever-cloud.com/doc/nodejs/)
- [Static Files Hosting](https://www.clever-cloud.com/doc/static-files/)
- [MySQL Add-on Guide](https://www.clever-cloud.com/doc/addons/mysql/)

---

## ✅ Checklist Final

- [ ] Credenciales de BD en Clever Cloud
- [ ] Backend deployado y en estado "Running"
- [ ] URL del backend actualizada en frontend
- [ ] Frontend compilado (`npm run build`)
- [ ] Frontend deployado y en estado "Running"
- [ ] CORS configurado
- [ ] Prueba de login en navegador ✅

---

**¡Tu Sistema ERP está listo para producción! 🚀**

Para más información, ver:
- `DEPLOYMENT_GUIDE.md` - Guía detallada
- `QUICK_DEPLOY.md` - Versión rápida
- `sistema-inventario-api/API_DOCS.md` - Documentación de API
