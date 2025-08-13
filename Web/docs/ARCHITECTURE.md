# Arquitectura del Sistema - Winmail2ZIP

## 📋 Índice

1. [Vista General](#vista-general)
2. [Arquitectura de Alto Nivel](#arquitectura-de-alto-nivel)
3. [Componentes del Sistema](#componentes-del-sistema)
4. [Flujos de Datos](#flujos-de-datos)
5. [Interfaces](#interfaces)
6. [Despliegue](#despliegue)
7. [Seguridad](#seguridad)
8. [Escalabilidad](#escalabilidad)

## 🎯 Vista General

### Propósito del Sistema
Winmail2ZIP es una aplicación web que convierte archivos TNEF (Transport Neutral Encapsulation Format) de Microsoft Outlook a archivos ZIP estándar, permitiendo a los usuarios extraer adjuntos de correo electrónico sin necesidad de Microsoft Outlook.

### Objetivos Arquitectónicos
- **Rendimiento**: Procesamiento rápido de archivos (< 30 segundos)
- **Seguridad**: Procesamiento seguro sin almacenamiento persistente
- **Escalabilidad**: Soporte para múltiples usuarios concurrentes
- **Mantenibilidad**: Código modular y bien documentado
- **Accesibilidad**: Cumplimiento WCAG 2.1 AA

### Restricciones Técnicas
- **Herramienta externa**: Dependencia de `tnef` para procesamiento TNEF
- **Sin persistencia**: No almacenamiento de archivos de usuario
- **Compatibilidad**: Soporte para navegadores modernos (ES2017+)

## 🏗️ Arquitectura de Alto Nivel

### Patrón Arquitectónico
La aplicación sigue el patrón **Client-Server** con arquitectura **SPA (Single Page Application)** en el frontend y **API REST** en el backend.

### Diagrama de Arquitectura
```
┌─────────────────┐    HTTP/HTTPS    ┌─────────────────┐
│                 │◄────────────────►│                 │
│   Cliente Web   │                  │   Servidor      │
│   (Next.js)     │                  │   (Node.js)     │
│                 │                  │                 │
└─────────────────┘                  └─────────────────┘
                                              │
                                              ▼
                                    ┌─────────────────┐
                                    │   Herramienta   │
                                    │     tnef        │
                                    └─────────────────┘
```

### Capas del Sistema

#### 1. Capa de Presentación (Frontend)
- **Tecnología**: Next.js 15, React 19, TypeScript
- **Responsabilidades**: UI/UX, validación de entrada, manejo de estado
- **Patrón**: Component-based architecture

#### 2. Capa de Aplicación (Backend)
- **Tecnología**: Next.js API Routes, Node.js
- **Responsabilidades**: Lógica de negocio, validación, procesamiento
- **Patrón**: RESTful API

#### 3. Capa de Infraestructura
- **Tecnología**: Sistema de archivos, herramienta tnef
- **Responsabilidades**: Procesamiento de archivos, limpieza temporal
- **Patrón**: Service layer

## 🔧 Componentes del Sistema

### Frontend Components

#### Core Components
```typescript
// Estructura de componentes principales
src/components/
├── FileUpload/           # Componente de subida de archivos
│   ├── FileUpload.tsx
│   ├── DragDropZone.tsx
│   └── FileValidator.tsx
├── Processing/           # Componente de procesamiento
│   ├── ProcessingStatus.tsx
│   └── ProgressBar.tsx
├── Download/            # Componente de descarga
│   └── DownloadButton.tsx
└── UI/                  # Componentes de interfaz
    ├── ThemeToggle.tsx
    ├── LanguageSelector.tsx
    └── CookieBanner.tsx
```

#### Context Providers
```typescript
src/lib/
├── theme/
│   └── ThemeContext.tsx    # Gestión de tema claro/oscuro
├── i18n/
│   └── LanguageContext.tsx # Gestión de idiomas
└── analytics/
    └── AnalyticsProvider.tsx # Gestión de analytics
```

### Backend Services

#### API Routes
```typescript
src/app/api/
├── convert/
│   └── route.ts          # Endpoint principal de conversión
├── health/
│   └── route.ts          # Health check endpoint
└── middleware.ts         # Middleware de seguridad
```

#### Core Services
```typescript
src/lib/services/
├── TNEFProcessor.ts      # Servicio de procesamiento TNEF
├── FileValidator.ts      # Servicio de validación
├── ZipCreator.ts         # Servicio de creación ZIP
└── TempFileManager.ts    # Gestión de archivos temporales
```

### Utilidades
```typescript
src/lib/utils/
├── security.ts           # Utilidades de seguridad
├── validation.ts         # Utilidades de validación
├── fileUtils.ts          # Utilidades de archivos
└── constants.ts          # Constantes del sistema
```

## 🔄 Flujos de Datos

### Flujo Principal: Conversión de Archivo

```mermaid
sequenceDiagram
    participant U as Usuario
    participant F as Frontend
    participant A as API
    participant T as TNEF Processor
    participant Z as ZIP Creator
    participant FS as File System

    U->>F: Subir archivo winmail.dat
    F->>F: Validar archivo (tamaño, tipo)
    F->>A: POST /api/convert
    A->>A: Rate limiting check
    A->>A: Validación de entrada
    A->>FS: Crear directorio temporal
    A->>FS: Guardar archivo temporal
    A->>T: Procesar con tnef
    T->>FS: Extraer archivos
    A->>Z: Crear ZIP
    Z->>FS: Generar archivo ZIP
    A->>F: Respuesta con ZIP
    F->>U: Descarga automática
    A->>FS: Limpieza automática
```

### Flujo de Seguridad

```mermaid
flowchart TD
    A[Request] --> B{Rate Limit?}
    B -->|No| C[Reject 429]
    B -->|Yes| D{Valid File Type?}
    D -->|No| E[Reject 400]
    D -->|Yes| F{File Size OK?}
    F -->|No| G[Reject 400]
    F -->|Yes| H{Valid Filename?}
    H -->|No| I[Reject 400]
    H -->|Yes| J[Process File]
    J --> K[Cleanup]
```

## 🔌 Interfaces

### API Endpoints

#### POST /api/convert
```typescript
// Request
Content-Type: multipart/form-data
Body: {
  file: File (winmail.dat)
}

// Response
Content-Type: application/zip
Headers: {
  'Content-Disposition': 'attachment; filename="attachments.zip"',
  'Cache-Control': 'no-store, no-cache, must-revalidate'
}
```

#### GET /api/health
```typescript
// Response
Content-Type: application/json
Body: {
  status: 'healthy' | 'unhealthy',
  timestamp: string,
  uptime: number,
  memory: object,
  version: string
}
```

### External Dependencies

#### tnef Tool
```bash
# Comando de procesamiento
tnef -C <output_dir> --overwrite <input_file>

# Salida esperada
# Archivos extraídos en output_dir
# Exit code: 0 (success) o 1 (error)
```

## 🚀 Despliegue

### Arquitectura de Despliegue

#### Opción 1: Docker (Recomendado)
```dockerfile
# Multi-stage build
FROM node:18-alpine AS builder
# Build stage

FROM node:18-alpine AS production
# Production stage with minimal dependencies
```

#### Opción 2: VPS
```bash
# Stack tecnológico
- Node.js 18+
- PM2 (Process Manager)
- Nginx (Reverse Proxy)
- tnef (System Tool)
```

#### Opción 3: Cloud Platforms
```yaml
# Railway/Render configuration
buildCommand: npm install && npm run build
startCommand: npm start
environment:
  NODE_ENV: production
```

### Configuración de Red
```nginx
# Nginx configuration
server {
    listen 80;
    server_name winmail2zip.com;
    
    # Security headers
    add_header X-Frame-Options DENY;
    add_header X-Content-Type-Options nosniff;
    add_header X-XSS-Protection "1; mode=block";
    
    # Proxy to Node.js
    location / {
        proxy_pass http://localhost:3000;
        proxy_set_header Host $host;
        proxy_set_header X-Real-IP $remote_addr;
    }
}
```

## 🔒 Seguridad

### Modelo de Seguridad

#### Autenticación y Autorización
- **Sin autenticación**: Aplicación pública
- **Rate limiting**: 10 requests/minuto por IP
- **Validación**: Estricta validación de entrada

#### Protección de Datos
- **En tránsito**: HTTPS obligatorio
- **En reposo**: No almacenamiento persistente
- **Procesamiento**: Directorios temporales aislados

#### Headers de Seguridad
```typescript
// Headers implementados
{
  'Strict-Transport-Security': 'max-age=31536000; includeSubDomains; preload',
  'Content-Security-Policy': 'default-src \'self\'; ...',
  'X-Frame-Options': 'DENY',
  'X-Content-Type-Options': 'nosniff',
  'Permissions-Policy': 'camera=(), microphone=(), ...'
}
```

### Gestión de Vulnerabilidades
- **Auditoría regular**: `npm audit`
- **Dependencias**: Actualización automática
- **Monitoreo**: Logs de seguridad
- **Respuesta**: Plan de respuesta a incidentes

## 📈 Escalabilidad

### Estrategias de Escalabilidad

#### Escalabilidad Horizontal
```yaml
# Docker Swarm / Kubernetes
services:
  winmail2zip:
    image: winmail2zip:latest
    replicas: 3
    ports:
      - "3000:3000"
    environment:
      - NODE_ENV=production
```

#### Optimizaciones de Rendimiento
- **Compresión**: Gzip habilitado
- **Caching**: Headers de cache optimizados
- **CDN**: Archivos estáticos en CDN
- **Load Balancing**: Distribución de carga

#### Monitoreo y Métricas
```typescript
// Métricas clave
- Response time: < 2s
- Throughput: 100 requests/min
- Error rate: < 1%
- Memory usage: < 512MB
- CPU usage: < 50%
```

### Límites del Sistema
- **Archivos**: Máximo 50MB por archivo
- **Concurrente**: 10 requests/minuto por IP
- **Tiempo**: Timeout de 60 segundos por request
- **Almacenamiento**: Sin persistencia

## 🔧 Mantenimiento

### Logging y Monitoreo
```typescript
// Estructura de logs
{
  timestamp: string,
  level: 'info' | 'warn' | 'error',
  message: string,
  metadata: {
    ip: string,
    userAgent: string,
    fileSize: number,
    processingTime: number
  }
}
```

### Backup y Recuperación
- **Código**: Git repository
- **Configuración**: Environment variables
- **Datos**: No aplicable (sin persistencia)

### Actualizaciones
- **Automáticas**: Dependencias de desarrollo
- **Manuales**: Dependencias de producción
- **Testing**: CI/CD pipeline

---

**Documento**: Arquitectura del Sistema  
**Versión**: 1.0.0  
**Fecha**: Diciembre 2024  
**Estándar**: IEEE 1471-2000 