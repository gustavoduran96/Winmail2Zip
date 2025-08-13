# Winmail2ZIP - Documentación del Proyecto

## 📋 Índice

1. [Descripción General](#descripción-general)
2. [Arquitectura del Sistema](#arquitectura-del-sistema)
3. [Instalación y Configuración](#instalación-y-configuración)
4. [Desarrollo](#desarrollo)
5. [Despliegue](#despliegue)
6. [Seguridad](#seguridad)
7. [SEO y Accesibilidad](#seo-y-accesibilidad)
8. [Mantenimiento](#mantenimiento)
9. [Contribución](#contribución)

## 🎯 Descripción General

### Propósito
Winmail2ZIP es una aplicación web moderna para convertir archivos `winmail.dat` de Microsoft Outlook a archivos ZIP. La aplicación utiliza el formato TNEF (Transport Neutral Encapsulation Format) para extraer adjuntos de correo electrónico.

### Características Principales
- ✨ **Interfaz moderna**: Diseño Apple HIG + iOS 26
- 🔄 **Drag & Drop**: Subida de archivos intuitiva
- 📱 **Responsive**: Funciona en todos los dispositivos
- ⚡ **Procesamiento rápido**: Usa herramientas nativas del sistema
- 🔒 **Seguro**: Procesamiento en el servidor con limpieza automática
- 🎨 **Dark Mode**: Soporte automático para modo oscuro
- 🌍 **Multiidioma**: Soporte para 10 idiomas

### Tecnologías Utilizadas
- **Frontend**: Next.js 15, React 19, TypeScript
- **Styling**: Tailwind CSS 4
- **Backend**: Node.js 18+, API Routes
- **Herramientas**: tnef (TNEF processing)
- **Deployment**: Docker, VPS, Cloud platforms

## 🏗️ Arquitectura del Sistema

### Estructura de Directorios
```
winmail2zip/
├── docs/                    # Documentación del proyecto
├── src/                     # Código fuente
│   ├── app/                # Next.js App Router
│   ├── components/         # Componentes React
│   └── lib/               # Utilidades y configuraciones
├── public/                 # Archivos estáticos
├── scripts/               # Scripts de utilidad
├── .github/               # Configuración de GitHub
└── config/                # Archivos de configuración
```

### Flujo de Procesamiento
1. **Upload**: Usuario sube archivo winmail.dat
2. **Validación**: Verificación de tipo y tamaño
3. **Procesamiento**: Extracción con decodificador universal + node-tnef
4. **Empaquetado**: Creación de archivo ZIP
5. **Descarga**: Entrega al usuario
6. **Limpieza**: Eliminación automática de archivos temporales

## 🛠️ Instalación y Configuración

### Requisitos del Sistema

#### Dependencias de Node.js
```bash
# Todas las dependencias se instalan automáticamente con npm install
# No se requieren herramientas externas del sistema

# Verificar que Node.js esté instalado
node --version  # Debe ser 18.0.0 o superior
npm --version   # Debe ser 8.0.0 o superior
```

#### Node.js
- **Versión**: 18.0.0 o superior
- **Gestor de paquetes**: npm 8.0.0 o superior

### Instalación Local

```bash
# 1. Clonar repositorio
git clone https://github.com/tu-usuario/winmail2zip.git
cd winmail2zip

# 2. Instalar dependencias
npm install

# 3. Verificar tnef
npm run check-tnef

# 4. Ejecutar en desarrollo
npm run dev

# 5. Construir para producción
npm run build
npm start
```

### Variables de Entorno

```bash
# .env.local
NEXT_PUBLIC_GA_ID=your-google-analytics-id
NODE_ENV=production
```

## 💻 Desarrollo

### Scripts Disponibles

```bash
# Desarrollo
npm run dev              # Servidor de desarrollo
npm run build           # Construcción para producción
npm run start           # Servidor de producción

# Calidad de código
npm run lint            # Verificación de ESLint
npm run lint:fix        # Corrección automática
npm run type-check      # Verificación de tipos TypeScript

# Seguridad
npm run security-audit  # Auditoría de vulnerabilidades
npm run security-fix    # Corrección automática de seguridad

# Utilidades
npm run cleanup-temp    # Limpieza de archivos temporales
npm run monitor-temp    # Monitoreo de archivos temporales
```

### Estándares de Código

#### TypeScript
- **Configuración**: `tsconfig.json`
- **Reglas**: Estrict mode habilitado
- **Linting**: ESLint con reglas de seguridad

#### React/Next.js
- **App Router**: Next.js 15 App Router
- **Componentes**: Funcionales con hooks
- **Estado**: Context API para temas e idiomas

#### CSS/Styling
- **Framework**: Tailwind CSS 4
- **Variables**: CSS custom properties
- **Responsive**: Mobile-first approach

## 🚀 Despliegue

### Opción 1: Docker (Recomendado)

```bash
# Construir imagen
docker build -t winmail2zip .

# Ejecutar contenedor
docker run -p 3000:3000 winmail2zip

# Con Docker Compose
docker-compose up -d
```

### Opción 2: VPS

```bash
# 1. Conectar al servidor
ssh usuario@servidor.com

# 2. Instalar dependencias
sudo apt update
sudo apt install nodejs npm tnef

# 3. Clonar y configurar
git clone https://github.com/tu-usuario/winmail2zip.git
cd winmail2zip
npm install
npm run build

# 4. Usar PM2
npm install -g pm2
pm2 start npm --name "winmail2zip" -- start
pm2 startup
pm2 save
```

### Opción 3: Plataformas Cloud

#### Railway
1. Conectar repositorio GitHub
2. Configurar variables de entorno
3. Deploy automático

#### Render
1. Conectar repositorio GitHub
2. Configurar como Web Service
3. Build Command: `npm install && npm run build`
4. Start Command: `npm start`

## 🔒 Seguridad

### Headers de Seguridad
- **HSTS**: Strict-Transport-Security
- **CSP**: Content-Security-Policy
- **X-Frame-Options**: DENY
- **X-Content-Type-Options**: nosniff
- **Permissions-Policy**: Control de permisos

### Validación de Entrada
- **Tamaño máximo**: 50MB por archivo
- **Tipos permitidos**: Solo archivos .dat
- **Rate limiting**: 10 requests/minuto por IP
- **Sanitización**: Validación de nombres de archivo

### Privacidad
- **GDPR**: Consentimiento explícito de cookies
- **Anonimización**: IP anonimizada en analytics
- **Retención**: Límite de 26 meses para datos
- **Limpieza**: Eliminación automática de archivos

### Auditoría de Seguridad
```bash
# Ejecutar auditoría
npm run security-audit

# Verificar tipos
npm run type-check

# Linting de seguridad
npm run lint
```

## 📈 SEO y Accesibilidad

### SEO Implementado
- **Meta tags**: Optimizados para winmail.dat
- **Schema markup**: WebApplication, HowTo, FAQPage
- **Sitemap**: XML automático
- **Robots.txt**: Configurado para crawlers
- **Performance**: Core Web Vitals optimizados

### Accesibilidad (WCAG 2.1 AA)
- **Contraste**: Ratios de 4.5:1 o superior
- **Navegación**: Soporte completo de teclado
- **Screen readers**: Aria labels y semántica HTML
- **Reduced motion**: Soporte para preferencias de usuario

### Monitoreo
- **Google Search Console**: Indexación y rendimiento
- **Google Analytics**: Métricas de usuario
- **PageSpeed Insights**: Core Web Vitals
- **Lighthouse**: Auditoría completa

## 🔧 Mantenimiento

### Monitoreo de Archivos Temporales
```bash
# Monitoreo en tiempo real
npm run monitor-temp

# Limpieza manual
npm run cleanup-temp
```

### Logs y Debugging
```bash
# Ver logs de PM2
pm2 logs winmail2zip

# Ver logs de Docker
docker logs winmail2zip

# Debug de tnef
tnef --verbose archivo.dat
```

### Backup y Recuperación
- **Configuración**: Backup de archivos de configuración
- **Código**: Control de versiones con Git
- **Datos**: No se almacenan datos persistentes

## 🤝 Contribución

### Proceso de Contribución
1. **Fork** el proyecto
2. **Crear rama** para feature (`git checkout -b feature/NuevaFuncionalidad`)
3. **Commit** cambios (`git commit -m 'Agregar nueva funcionalidad'`)
4. **Push** a la rama (`git push origin feature/NuevaFuncionalidad`)
5. **Abrir Pull Request**

### Estándares de Contribución
- **Commits**: Mensajes descriptivos en español
- **Código**: Seguir estándares de ESLint
- **Tests**: Incluir tests para nuevas funcionalidades
- **Documentación**: Actualizar documentación relevante

### Reporte de Bugs
- **Template**: Usar template de GitHub Issues
- **Reproducción**: Pasos claros para reproducir
- **Información**: Sistema operativo, versión de Node.js
- **Logs**: Incluir logs de error relevantes

## 📄 Licencia

Este proyecto está bajo la Licencia MIT. Ver [LICENSE](LICENSE) para más detalles.

## 📞 Soporte

### Canales de Soporte
- **GitHub Issues**: Para bugs y feature requests
- **Documentación**: Esta documentación
- **Email**: soporte@winmail2zip.com

### Recursos Adicionales
- [Documentación de tnef](https://github.com/verdammelt/tnef)
- [Next.js Documentation](https://nextjs.org/docs)
- [Tailwind CSS Documentation](https://tailwindcss.com/docs)

---

**Versión**: 1.0.0  
**Última actualización**: Diciembre 2024  
**Mantenido por**: Equipo Winmail2ZIP 