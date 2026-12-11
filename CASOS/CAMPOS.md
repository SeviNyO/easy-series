# CASO 10 — Campos: valores, null y lista de textos

> Rutas de código desde la raíz del proyecto.

**Elige un caso. Sustituye la línea existente; no la dupliques.** Cambia los nombres del ejemplo por los de tu API.

## 0 · Cualquier campo puede ser `null`

**Archivo: `serie_dto.dart` → `fromJson`.** Elige solo el tipo de tu campo:
```dart
// String:
name: json['name'] as String? ?? '',
// int:
id: (json['id'] as num?)?.toInt() ?? 0,
// double (si tu campo es double):
rating: (json['rating'] as num?)?.toDouble() ?? 0.0,
// List<String>:
genres: List<String>.from((json['genres'] as List?) ?? []),
```
`??` da un valor cuando viene `null`. **No copies todas las líneas.**

**Archivo: `favorite_serie_entity.dart`:** por cada campo, guarda en `toMap()` y lee en `fromMap()`.

**En `fromMap()`**, para filas antiguas:
```dart
// Texto:
campo: map['campo'] as String? ?? '',
// Lista guardada como JSON:
genres: List<String>.from(
  jsonDecode((map['genres'] as String?) ?? '[]') as List,
),
```
**`favorite_dao.dart`: no cambiar.**

**¿`table favorites has no column named image`?** Es la base vieja. Si no necesitas conservar sus datos: desinstala la app del emulador y vuelve a instalarla con **Run**. Si necesitas conservarlos: **no desinstales**; se requiere migración en `app_database.dart`. Editar `onCreate` no actualiza una base ya instalada.

## 1 · Un objeto, pero solo quieres UN atributo

Ejemplo: `{"image":{"medium":"foto.jpg"}}` o `{"rating":{"average":8.2}}`.

**Archivo: `lib/features/home/infrastructure/remote/serie_dto.dart` → `fromJson`.** Elige solo la línea de tu tipo:

```dart
// String: reemplaza la asignación de un campo String (ej. image).
image: (json['image'] as Map<String, dynamic>?)?['medium'] as String? ?? '',
```
```dart
// double: para un campo declarado double.
rating: ((json['rating'] as Map<String, dynamic>?)?['average'] as num?)
    ?.toDouble() ?? 0.0,
```
```dart
// int: para un campo declarado int.
rating: ((json['rating'] as Map<String, dynamic>?)?['votes'] as num?)
    ?.toInt() ?? 0,
```

**Tipo de `rating`:** revisa DTO, `serie.dart` y `favorite_serie_entity.dart`. Los tres deben aceptar el valor elegido (`Object` acepta texto o número). Si declaraste `String`, convierte el número a texto en el DTO.

**Pantalla:** `serie_detail_page.dart` → `Text('${serie.rating}')`.

**Sin cambios:** repositorios y DAO. En Favoritos, comprueba que `toMap()` guarde el campo.

## 2 · Lista de textos (`genres` de TVMaze)

Ejemplo: `{"genres":["Drama","Comedy","Romance"]}`.

**1 · `serie_dto.dart`:** campo, argumento de constructor (si falta) y `fromJson`:
```dart
final List<String> genres;
required this.genres,
genres: List<String>.from((json['genres'] as List?) ?? []),
```
**¿Lista `null`?** `?? []` la cubre. **¿Elementos `null`?** Usa esta alternativa:
```dart
genres: ((json['genres'] as List?) ?? [])
    .map((item) => item as String? ?? '')
    .toList(),
```
**Elige una sola asignación `genres:`.** Si el campo o el argumento ya existe, **sustitúyelo**, no lo dupliques.

**2 · `serie.dart`:** campo y argumento del constructor:
```dart
final List<String> genres;
required this.genres,
```

**3 · `serie_repository_impl.dart` → `_toSerie`:**
```dart
genres: dto.genres,
```

**4 · `serie_detail_page.dart` → `children: [`:**
```dart
Text(serie.genres.join(', ')),
```

**5 · `favorite_serie_entity.dart`:** importa `dart:convert`; campo, constructor, `fromMap` y `toMap`:
```dart
final List<String> genres;
required this.genres,
genres: List<String>.from(
  jsonDecode((map['genres'] as String?) ?? '[]') as List,
),
'genres': jsonEncode(genres),
```

**6 · `favorite_repository_impl.dart`:** `genres: entity.genres,` en `getFavorites()`; `genres: serie.genres,` en `addFavorite()`.

**7 · `app_database.dart`:** columna `genres text`. Si falta en la base instalada, necesita migración; desinstalar la app también crea la tabla nueva, pero borra sus datos. **`favorite_dao.dart`:** sin cambios. No uses `Map` para una lista de textos.
