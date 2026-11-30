# ADRANS Flutter local

Aplicación académica Flutter con persistencia SQLite local. Todos los datos se
guardan en el dispositivo y las funciones principales trabajan sin conexión.

## Funcionalidad

- ciclo académico activo;
- cursos y horarios;
- agenda de tareas;
- evaluaciones y calificaciones;
- almacenamiento local de PDF e imágenes de hasta 10 MB;
- preferencias de notificación;
- perfil local del estudiante.

## Ejecutar

No se requieren URL, claves ni servicios externos.

```powershell
flutter pub get
flutter run
```

Para Flutter Web, los binarios SQLite requeridos ya están incluidos en `web/`.
Durante el desarrollo conviene mantener un puerto fijo porque el navegador
separa el almacenamiento local por origen:

```powershell
flutter run -d chrome --web-port 8080
```

## Persistencia

- Android/iOS/macOS: archivo privado `adrans.db` administrado por SQLite.
- Web: la misma base SQLite se persiste en IndexedDB mediante WebAssembly.
- Desinstalar la aplicación, borrar sus datos o limpiar el almacenamiento del
  sitio elimina la información local.
- No existe sincronización entre dispositivos ni recuperación de cuenta.

## Estructura

- `lib/main.dart`: inicialización de SQLite y arranque de la aplicación.
- `lib/src/app.dart`: interfaces Flutter y navegación.
- `lib/src/adrans_repository.dart`: esquema SQLite, consultas y persistencia.
- `web/sqlite3.wasm` y `web/sqflite_sw.js`: motor y worker para Flutter Web.
- `design_reference/`: capturas y exportación HTML de referencia.
- `assets/`: recursos del logotipo ADRANS.
- `supabase/`: esquema anterior conservado únicamente como referencia; no es
  utilizado por la aplicación.

Si se actualiza `sqflite_common_ffi_web`, vuelve a generar los recursos web:

```powershell
dart run sqflite_common_ffi_web:setup --force
```
