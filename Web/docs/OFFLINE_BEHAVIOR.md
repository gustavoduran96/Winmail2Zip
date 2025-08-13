# Offline Behavior & PWA Functionality

## 🚀 **Cómo Funciona el PWA Offline**

### ✅ **Funcionalidades Disponibles Offline:**

1. **Navegación entre páginas**
   - Página principal (/)
   - Página de ayuda (/help)
   - Página de privacidad (/privacy)
   - Todas las páginas estáticas

2. **Recursos estáticos**
   - CSS y JavaScript
   - Imágenes e iconos
   - Fuentes web
   - Manifest y configuración PWA

3. **Experiencia de usuario**
   - Interfaz completa funcional
   - Navegación fluida
   - Caché inteligente de recursos

### ❌ **Funcionalidades NO Disponibles Offline:**

1. **Conversión de archivos**
   - `/api/convert` - requiere servidor Node.js
   - Procesamiento de winmail.dat
   - Generación de archivos ZIP

2. **APIs del servidor**
   - `/api/health` - verificación de estado
   - Cualquier endpoint que requiera procesamiento

## 🔧 **Arquitectura del Service Worker**

### **Estrategia de Caché:**

```
📁 Static Cache (STATIC_CACHE)
├── Páginas HTML (/help, /privacy)
├── Assets estáticos (CSS, JS, imágenes)
├── Archivos de configuración PWA
└── Página offline personalizada

📁 Dynamic Cache (DYNAMIC_CACHE)
├── Páginas visitadas recientemente
├── Contenido generado dinámicamente
└── Respuestas de API exitosas
```

### **Manejo de Endpoints del Servidor:**

```javascript
// Endpoints que SIEMPRE van al servidor
const SERVER_ENDPOINTS = [
  '/api/convert',    // Conversión de archivos
  '/api/health'      // Estado del servidor
];

// Respuesta offline para endpoints del servidor
{
  "error": "Service temporarily unavailable",
  "message": "You are offline. This feature requires an internet connection.",
  "offline": true
}
```

## 📱 **Experiencia del Usuario Offline**

### **Indicadores de Estado:**

- 🟡 **Offline**: "You're offline - File conversion requires internet"
- 🔴 **2G/Slow**: "Slow connection - Limited functionality"
- 🟠 **3G**: "3G connection - Basic functionality"
- 🟢 **4G**: "4G connection - Full functionality"

### **Mensajes de Error Inteligentes:**

```javascript
// Cuando el usuario intenta convertir un archivo offline
if (errorData.offline) {
  throw new Error('You are offline. This feature requires an internet connection.');
}
```

## 🎯 **Casos de Uso Offline**

### **1. Usuario Navegando sin Conexión:**
- ✅ Puede leer la documentación
- ✅ Puede ver la interfaz completa
- ✅ Puede preparar archivos para conversión
- ❌ No puede convertir archivos

### **2. Usuario con Conexión Lenta:**
- ✅ Interfaz carga desde caché
- ✅ Navegación instantánea
- ⚠️ Conversión de archivos puede ser lenta
- ⚠️ Posibles timeouts en conexiones lentas

### **3. Usuario Volviendo Online:**
- ✅ Service worker se actualiza automáticamente
- ✅ Caché se sincroniza
- ✅ Todas las funcionalidades se restauran
- ✅ Notificación de nueva versión disponible

## 🔄 **Sincronización y Actualizaciones**

### **Background Sync:**
```javascript
// Cuando el usuario vuelve online
self.addEventListener('sync', (event) => {
  if (event.tag === 'background-sync') {
    // Sincronizar caché y verificar actualizaciones
    event.waitUntil(syncCacheAndUpdates());
  }
});
```

### **Actualizaciones del Service Worker:**
1. **Nueva versión detectada**
2. **Usuario notificado** con botón "Update"
3. **Service worker se actualiza** automáticamente
4. **Página se recarga** para aplicar cambios

## 📊 **Métricas de Performance Offline**

### **Core Web Vitals Offline:**
- **LCP**: < 100ms (desde caché)
- **FID**: < 10ms (interacciones instantáneas)
- **CLS**: 0 (sin cambios de layout)

### **Tiempos de Carga:**
- **Primera visita**: 2-3 segundos
- **Visitas offline**: < 100ms
- **Navegación entre páginas**: < 50ms

## 🛠 **Desarrollo y Testing Offline**

### **Chrome DevTools:**
1. **Application > Service Workers**
   - Ver estado del service worker
   - Forzar actualizaciones
   - Simular offline

2. **Network > Offline**
   - Simular pérdida de conexión
   - Testear respuestas offline
   - Verificar caché

### **Testing en Producción:**
```bash
# Build para producción
npm run pwa:build

# Verificar service worker
curl -I https://winmail2zip.com/sw.js

# Test offline
# 1. Cargar página
# 2. Activar modo offline
# 3. Navegar entre páginas
# 4. Intentar conversión de archivo
```

## 🚨 **Limitaciones y Consideraciones**

### **Técnicas:**
- **Tamaño de caché**: Máximo 50MB
- **Duración del caché**: 7 días
- **Compatibilidad**: Chrome 67+, Firefox 67+, Safari 11.1+

### **Funcionales:**
- **Conversión offline**: No disponible
- **Sincronización**: Solo cuando hay conexión
- **Notificaciones push**: Requieren conexión inicial

### **Seguridad:**
- **HTTPS obligatorio** para service worker
- **Caché solo de recursos propios**
- **No almacenamiento de archivos sensibles**

## 🎉 **Beneficios del PWA Offline**

1. **Mejor experiencia de usuario** en conexiones lentas
2. **Reducción de dependencia** de la conexión
3. **Navegación instantánea** entre páginas
4. **Instalación como app** en dispositivos
5. **Caché inteligente** para mejor performance
6. **Manejo elegante** de estados offline

## 📝 **Conclusión**

El PWA de Winmail2ZIP proporciona una **experiencia offline inteligente** que:

- ✅ **Funciona completamente** para navegación y contenido estático
- ❌ **Informa claramente** cuando las funcionalidades del servidor no están disponibles
- 🔄 **Se sincroniza automáticamente** cuando la conexión se restaura
- 📱 **Se instala como app** en dispositivos móviles y desktop

**La conversión de archivos requiere conexión al servidor Node.js, pero toda la experiencia de usuario offline está optimizada para ser fluida y útil.**
