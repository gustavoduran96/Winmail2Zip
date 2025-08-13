# Winmail2Zip - App Nativa Multiplataforma

## 📱 Descripción
Winmail2Zip es una aplicación nativa para iOS, iPadOS y macOS que convierte archivos winmail.dat a formato ZIP utilizando la API de Vercel existente.

## 🎯 Características
- ✅ Conversión de archivos winmail.dat a ZIP
- ✅ Soporte multiplataforma (iOS, iPadOS, macOS)
- ✅ Interfaz nativa siguiendo Apple HIG
- ✅ Soporte multiidioma (EN/ES)
- ✅ Temas claro/oscuro
- ✅ Drag & drop (macOS)
- ✅ Integración con Files app (iOS/iPadOS)

## 🛠️ Requisitos Técnicos
- **Xcode:** 15.0+
- **iOS:** 17.0+
- **macOS:** 14.0+
- **Swift:** 5.9+
- **SwiftUI:** Framework principal

## 🏗️ Estructura del Proyecto
```
Winmail2Zip/
├── Models/           # Modelos de datos
├── Views/            # Vistas SwiftUI
│   ├── Shared/      # Componentes reutilizables
│   ├── Main/        # Vista principal
│   ├── Settings/    # Configuraciones
│   ├── Help/        # Ayuda
│   └── Privacy/     # Privacidad
├── ViewModels/       # Lógica de negocio
├── Services/         # Servicios (Network, File, Localization)
├── Utils/            # Utilidades y extensiones
└── Resources/        # Localización y assets
```

## 🚀 Instalación y Desarrollo

### 1. Clonar el repositorio
```bash
git clone [URL_DEL_REPOSITORIO]
cd Winmail2Zip
```

### 2. Abrir en Xcode
```bash
open Winmail2Zip.xcodeproj
```

### 3. Configurar targets
- Seleccionar el target deseado (iOS, iPadOS, macOS)
- Configurar el bundle identifier
- Verificar los deployment targets

### 4. Compilar y ejecutar
- Seleccionar un simulador o dispositivo
- Presionar Cmd+R para compilar y ejecutar

## 📋 Estado del Desarrollo
- [x] **FASE 1:** Configuración del proyecto ✅
- [ ] **FASE 2:** Servicios core
- [ ] **FASE 3:** Modelos y ViewModels
- [ ] **FASE 4:** Vistas compartidas
- [ ] **FASE 5:** Implementación por plataforma
- [ ] **FASE 6:** Funcionalidades avanzadas
- [ ] **FASE 7:** Testing y optimización
- [ ] **FASE 8:** Finalización y deployment

## 🔧 Configuración de la API
La aplicación se conecta al endpoint `/api/convert` de Vercel:
- **URL Base:** https://winmail2zip.vercel.app
- **Endpoint:** /api/convert
- **Método:** POST
- **Formato:** multipart/form-data

## 🌐 Soporte Multiidioma
- **Inglés (EN):** Idioma por defecto
- **Español (ES):** Soporte completo
- Cambio dinámico de idioma en tiempo real

## 🎨 Temas
- **Tema Claro:** Colores claros y legibles
- **Tema Oscuro:** Colores oscuros para uso nocturno
- **Automático:** Seguimiento del sistema

## 📱 Plataformas Soportadas

### iOS
- iPhone con UI adaptativa
- Soporte para orientaciones portrait y landscape
- Integración con Files app

### iPadOS
- iPad con soporte para múltiples ventanas
- NavigationSplitView para mejor uso del espacio
- Soporte para drag & drop entre apps

### macOS
- Ventanas redimensionables
- Menús nativos
- Soporte para múltiples ventanas
- Integración con Finder

## 🧪 Testing
- Unit tests para ViewModels
- UI tests para cada plataforma
- Testing de integración con API
- Testing de manejo de errores

## 📚 Documentación
- [Apple Human Interface Guidelines](https://developer.apple.com/design/human-interface-guidelines/)
- [SwiftUI Documentation](https://developer.apple.com/documentation/swiftui/)
- [Multiplatform App Development](https://developer.apple.com/tutorials/swiftui-concepts)

## 👨‍💻 Desarrollador
**Gustavo Orlando Durán Bustos**
- Proyecto: Winmail2Zip
- Versión: 1.0.0

## 📄 Licencia
Este proyecto está bajo licencia [TIPO_DE_LICENCIA].

---

*Última actualización: Diciembre 2025*
*Versión del documento: 1.0*
