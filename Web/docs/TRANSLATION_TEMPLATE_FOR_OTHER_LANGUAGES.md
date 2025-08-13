# Plantilla para Crear Archivos de Traducción de Otros Idiomas

## Estructura de Archivos

```
src/lib/i18n/
├── index.ts                 # Exporta todo
├── types.ts                 # Tipos y configuración
├── languages.ts             # Configuración de idiomas
├── translations/
│   ├── en.ts               # Inglés ✅ COMPLETADO
│   ├── es.ts               # Español ✅ COMPLETADO
│   ├── zh.ts               # Chino (por crear)
│   ├── hi.ts               # Hindi (por crear)
│   ├── ar.ts               # Árabe (por crear)
│   ├── pt.ts               # Portugués (por crear)
│   ├── bn.ts               # Bengalí (por crear)
│   ├── ru.ts               # Ruso (por crear)
│   ├── ja.ts               # Japonés (por crear)
│   └── de.ts               # Alemán (por crear)
└── useLanguage.ts           # Hook de uso
```

## Cómo Crear un Nuevo Archivo de Traducción

### 1. Crear el archivo de traducción

**Ejemplo para Chino (`src/lib/i18n/translations/zh.ts`):**

```typescript
import { Translations } from '../types';

export const zh: Translations = {
  // Main page translations
  mainTitle: 'Winmail2ZIP',
  mainSubtitle: '将 winmail.dat 转换为 ZIP',
  dropFile: '在此处拖放您的 winmail.dat 文件',
  orClickToBrowse: '或点击浏览',
  supportsDatFiles: '支持来自 Microsoft Outlook 的 .dat 文件',
  readingFile: '正在读取文件...',
  processingFile: '正在处理 winmail.dat 文件...',
  successMessage: '成功将 winmail.dat 转换为 ZIP 文件！',
  errorMessage: '处理 winmail.dat 文件失败。请检查文件是否有效。',
  attachments: '附件',
  footerDescription: '将 Microsoft Outlook winmail.dat 文件转换为 ZIP 存档',
  filesProcessedTemporarily: '文件临时处理并自动删除',
  noFilesStored: '我们的服务器上不永久存储任何文件',
  processingInMemory: '处理在内存和临时目录中进行',
  helpAndFaq: '帮助和常见问题',
  learnMore: '了解更多关于隐私和安全的信息 →',
  cookieClearDataLink: '清除所有数据',
  cookieClearDataTooltip: '清除所有分析数据并重置 cookie 首选项',

  // File size units
  bytes: '字节',
  kilobytes: '千字节',
  megabytes: '兆字节',
  gigabytes: '千兆字节',

  // ... continuar con todas las traducciones
};
```

### 2. Actualizar el archivo index.ts

**Agregar la nueva traducción en `src/lib/i18n/index.ts`:**

```typescript
export * from './types';
export * from './languages';
export * from './useLanguage';

// Importar todas las traducciones
import { en } from './translations/en';
import { es } from './translations/es';
import { zh } from './translations/zh'; // ✅ NUEVO

// Exportar el objeto de traducciones
export const translations = {
  en,
  es,
  zh, // ✅ NUEVO
  // TODO: Agregar otros idiomas cuando estén listos
  // hi: await import('./translations/hi').then(m => m.hi),
  // ar: await import('./translations/ar').then(m => m.ar),
  // pt: await import('./translations/pt').then(m => m.pt),
  // bn: await import('./translations/bn').then(m => m.bn),
  // ru: await import('./translations/ru').then(m => m.ru),
  // ja: await import('./translations/ja').then(m => m.ja),
  // de: await import('./translations/de').then(m => m.de),
};
```

## Ventajas de la Nueva Estructura

✅ **Archivos separados**: Cada idioma en su propio archivo
✅ **Fácil mantenimiento**: Cambios en un idioma no afectan otros
✅ **Colaboración**: Traductores pueden trabajar en archivos separados
✅ **Control de versiones**: Mejor seguimiento de cambios por idioma
✅ **Escalabilidad**: Fácil agregar nuevos idiomas
✅ **Debugging**: Más fácil encontrar errores de traducción

## Pasos para Agregar un Nuevo Idioma

1. **Crear el archivo de traducción** en `src/lib/i18n/translations/[idioma].ts`
2. **Traducir todas las cadenas** usando la interfaz `Translations`
3. **Actualizar el archivo index.ts** para incluir el nuevo idioma
4. **Probar la traducción** en la aplicación
5. **Verificar RTL** si es necesario (árabe)

## Notas Importantes

- **Mantener la estructura**: Todas las claves deben coincidir exactamente
- **Validación de tipos**: TypeScript verificará que todas las traducciones estén completas
- **Consistencia**: Usar el mismo tono y estilo en todo el idioma
- **Contexto cultural**: Adaptar expresiones idiomáticas cuando sea apropiado
- **RTL**: El árabe se detecta automáticamente y se aplica RTL

## Archivos Completados

- ✅ **Inglés (en)**: `src/lib/i18n/translations/en.ts`
- ✅ **Español (es)**: `src/lib/i18n/translations/es.ts`
- 🔄 **Chino (zh)**: Por crear
- 🔄 **Hindi (hi)**: Por crear
- 🔄 **Árabe (ar)**: Por crear
- 🔄 **Portugués (pt)**: Por crear
- 🔄 **Bengalí (bn)**: Por crear
- 🔄 **Ruso (ru)**: Por crear
- 🔄 **Japonés (ja)**: Por crear
- 🔄 **Alemán (de)**: Por crear

## Próximos Pasos

1. **Probar la nueva estructura** con inglés y español
2. **Crear traducciones** para los idiomas prioritarios
3. **Implementar carga dinámica** si se desea optimizar el rendimiento
4. **Agregar validación** de traducciones completas
5. **Crear scripts de migración** para el archivo original
