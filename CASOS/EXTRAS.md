## !! CASO 12 — Otros cambios frecuentes

> Rutas de código desde la raíz del proyecto.

**URL del backend de esta práctica:** `lib/features/home/infrastructure/remote/serie_api.dart`, `baseUrl`, `seriesPath` y `searchPath` (ver caso 9).

**Pantalla inicial:** `lib/main.dart`. Antes: `home: OnBoardingPage()`; después: `home: const MainPage()` (añade el import de `MainPage`).

**Orden de pestañas:** `lib/features/main/main_page.dart`: mueve `pages` y sus `NavigationDestination` **juntos**.

**Base SQLite existente:** cambiar `onCreate` en `lib/core/app_database.dart` no actualiza instalaciones anteriores. Para conservar datos necesitas migración `onUpgrade` y subir `version`; reinstala solo si puedes perder esos datos.
