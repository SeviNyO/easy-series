# CASO 11 — Atributos dentro de listas u objetos

> Elige **una opción** según el JSON. Rutas de código desde la raíz del proyecto. Sustituye el campo existente; si no existe, añádelo al campo, constructor y conversión del repositorio.

## A · Lista de objetos: guardar solo un atributo de cada uno

Ejemplo:
```json
{
  "genres": [
    {
      "name": "Drama"
    },
    {
      "name": null
    }
  ]
}
```

**1 · `lib/features/home/infrastructure/remote/serie_dto.dart`:** campo y asignación en `SerieDto.fromJson`:
```dart
final List<String> genres;
// En el constructor, solo si el argumento no existe:
required this.genres,
// En SerieDto.fromJson:
genres: ((json['genres'] as List?) ?? [])
    .map((item) => (item as Map?)?['name'] as String? ?? '')
    .toList(),
```
`?? []` cubre lista nula; `?? ''` cubre objeto o `name` nulo.

**2 · `lib/features/home/domain/serie.dart`:**
```dart
final List<String> genres;
// En el constructor, solo si el argumento no existe:
required this.genres,
```

**3 · `lib/features/home/infrastructure/serie_repository_impl.dart` → `_toSerie`:**
```dart
genres: dto.genres,
```

**4 · `lib/features/home/presentation/serie_detail_page.dart` → `children: [`:**
```dart
Text(serie.genres.join(', ')),
```

**5 · `lib/features/favorites/infrastructure/local/favorite_serie_entity.dart`:** importa `dart:convert`; campo, `fromMap` y `toMap`:
```dart
final List<String> genres;
// En el constructor, solo si el argumento no existe:
required this.genres,
// En fromMap:
genres: List<String>.from(
  jsonDecode((map['genres'] as String?) ?? '[]') as List,
),
'genres': jsonEncode(genres),
```

**6 · `lib/features/favorites/infrastructure/favorite_repository_impl.dart`:**
```dart
// En getFavorites(), al crear Serie:
genres: entity.genres,
// En addFavorite(), al crear FavoriteSerieEntity:
genres: serie.genres,
```

**7 · `lib/core/app_database.dart` → tabla `favorites`:** necesita columna `genres text`. Si ya está, no la agregues otra vez. Si falta en la base **instalada**, necesitas migración; editar `onCreate` o subir `version` solamente no la añade. Desinstalar la app crea la tabla nueva, pero **borra favoritos**. `favorite_dao.dart` no cambia.

### Si el atributo elegido es `int` o `double`

En pasos 1, 2 y 5 usa **el mismo tipo**: `List<int>` o `List<double>`. Cambia la asignación de `fromJson` por **una**:
```dart
// List<int>:
genres: ((json['genres'] as List?) ?? [])
    .map((item) => ((item as Map?)?['votes'] as num?)?.toInt() ?? 0)
    .toList(),
```
```dart
// List<double>:
genres: ((json['genres'] as List?) ?? [])
    .map((item) => ((item as Map?)?['score'] as num?)?.toDouble() ?? 0.0)
    .toList(),
```
En el paso 5, sustituye **solo `fromMap`**:
```dart
// List<int>:
genres: List<int>.from(
  jsonDecode((map['genres'] as String?) ?? '[]') as List,
),
// List<double>:
genres: (jsonDecode((map['genres'] as String?) ?? '[]') as List)
    .map((value) => (value as num).toDouble())
    .toList(),
```
Los pasos 3, 4, 6 y 7 no cambian.

## B · Lista de objetos: conservar cada objeto completo

Ejemplo:
```json
{
  "genres": [
    {
      "name": "Drama",
      "votes": 5
    },
    {
      "name": "Comedy",
      "votes": 2
    }
  ]
}
```

**1 · `serie_dto.dart` → campo, constructor y `fromJson`:**
```dart
// Dentro de class SerieDto:
final List<Map<String, dynamic>> genres;
// Dentro del constructor, solo si falta:
required this.genres,
// Dentro de SerieDto.fromJson:
genres: ((json['genres'] as List?) ?? [])
    .whereType<Map>()
    .map((item) => Map<String, dynamic>.from(item))
    .toList(),
```
**2 · `serie.dart` → campo y constructor:**
```dart
// Campo:
final List<Map<String, dynamic>> genres;
// Constructor, solo si falta:
required this.genres,
```
**3 · `serie_repository_impl.dart` → `_toSerie`:** `genres: dto.genres,`.

**4 · `serie_detail_page.dart` → `children: [`:**
```dart
...serie.genres.map(
  (item) => Text('${item['name']}: ${item['votes']}'),
),
```
Aquí `...` **sí se escribe**: inserta un widget por objeto.

**5 · `favorite_serie_entity.dart` → importa `dart:convert`; campo, constructor, `fromMap` y `toMap`:**
```dart
// Campo:
final List<Map<String, dynamic>> genres;
// Constructor, solo si falta:
required this.genres,
// En fromMap:
genres: (jsonDecode((map['genres'] as String?) ?? '[]') as List)
    .whereType<Map>()
    .map((item) => Map<String, dynamic>.from(item))
    .toList(),
// En toMap:
'genres': jsonEncode(genres),
```
**6 · `favorite_repository_impl.dart`:** en `getFavorites()` → `genres: entity.genres,`; en `addFavorite()` → `genres: serie.genres,`.

**7 · `app_database.dart`:** columna `genres text`. Si la base instalada no la tiene, sigue la regla de migración del paso 7 de la opción A. `favorite_dao.dart` no cambia.

## C · Conservar un objeto completo (`rating`)

**1 · `serie_dto.dart` → campo, constructor y `fromJson`:**
```dart
// Campo:
final Map<String, dynamic> rating;
// Constructor, solo si falta:
required this.rating,
// En fromJson:
rating: Map<String, dynamic>.from((json['rating'] as Map?) ?? {}),
```
**2 · `serie.dart` → campo y constructor:**
```dart
// Campo:
final Map<String, dynamic> rating;
// Constructor, solo si falta:
required this.rating,
```
**3 · `serie_repository_impl.dart` → `_toSerie`:** `rating: dto.rating,`.

**4 · `serie_detail_page.dart` → `children: [`:**
```dart
Text('${serie.rating['average'] ?? 'Sin puntaje'}'),
```
**5 · `favorite_serie_entity.dart` → importa `dart:convert`; campo, constructor, `fromMap` y `toMap`:**
```dart
// Campo:
final Map<String, dynamic> rating;
// Constructor, solo si falta:
required this.rating,
// En fromMap:
rating: Map<String, dynamic>.from(
  jsonDecode((map['rating'] as String?) ?? '{}') as Map,
),
// En toMap:
'rating': jsonEncode(rating),
```
En `toMap()`, **reemplaza** `'rating': rating,`; no dejes ambas líneas.

**6 · `favorite_repository_impl.dart`:** en `getFavorites()` → `rating: entity.rating,`; en `addFavorite()` → `rating: serie.rating,`.

**7 · `app_database.dart`:** columna `rating text`. Si la base instalada no la tiene, sigue la regla de migración del paso 7 de la opción A. `favorite_dao.dart` no cambia.
