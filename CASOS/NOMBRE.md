## !! CASO 2 — Cambiar el nombre **en este proyecto**

> Rutas de código desde la raíz del proyecto.

### Paso 1 · Solo nombre visible (suele ser suficiente)

Cambia «Easy Shop» por el nombre solicitado, por ejemplo «Mi Tienda»:

**`android/app/src/main/AndroidManifest.xml` — línea 4**

Antes: `android:label="Easy Shop"`

Después: `android:label="Mi Tienda"`

**`lib/main.dart` — línea 18**

Antes: `title: 'Easy Shop',`

Después: `title: 'Mi Tienda',`

**`lib/features/main/main_page.dart` — línea 37**

Antes: `appBar: AppBar(title: Text('Easy Shop')),`

Después: `appBar: AppBar(title: Text('Mi Tienda')),`

**`lib/features/onboarding/onboarding_page.dart` — línea 7**

Antes: `static const String title = 'Easy Shop';`

Después: `static const String title = 'Mi Tienda';`

**`ios/Runner/Info.plist` — `CFBundleDisplayName`, línea 10**

Antes: `<string>Easy Shop</string>`

Después: `<string>Mi Tienda</string>`

Si usarás web, cambia el nombre también en `web/index.html` y `web/manifest.json`. **Puedes parar aquí:** no tienes que renombrar carpetas, base de datos ni paquetes.

### Paso 2 · Solo si piden renombrar el paquete Dart

**`pubspec.yaml` — línea 1**

Antes: `name: easy_shop`

Después: `name: mi_tienda`

En **todos los imports de `lib/`**, cambia solo el prefijo:

Antes: `import 'package:easy_shop/core/service_locator.dart';`

Después: `import 'package:mi_tienda/core/service_locator.dart';`

No renombres las clases. Si el editor marca imports sin resolver, usa la acción **Pub get** del editor y luego Restart/Run.

### Paso 3 · Solo si debe instalarse *junto a* la app original

**`android/app/build.gradle.kts` — líneas 8 y 19**

Antes: `namespace = "pe.edu.upc.easy_shop"` y `applicationId = "pe.edu.upc.easy_shop"`

Después: `namespace = "pe.edu.upc.mi_tienda"` y `applicationId = "pe.edu.upc.mi_tienda"`

**`android/app/src/main/kotlin/pe/edu/upc/easy_shop/MainActivity.kt`**

Antes: `package pe.edu.upc.easy_shop`

Después: `package pe.edu.upc.mi_tienda`

Mueve **ese mismo archivo**, sin crear otro proyecto, a `kotlin/pe/edu/upc/mi_tienda/MainActivity.kt`.

**`ios/Runner.xcodeproj/project.pbxproj` — busca `PRODUCT_BUNDLE_IDENTIFIER`**

Antes: `pe.edu.upc.easyShop`

Después: `pe.edu.upc.miTienda`

Cambia todas las apariciones de la app y conserva el sufijo `.RunnerTests` donde aparezca.

> `lib/core/app_database.dart` contiene `easy_shop.db` o `easy_shop.db`. **No hace falta cambiarlo.** Si lo cambias, obtendrás otra base sin los favoritos/carrito anteriores.
