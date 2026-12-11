# CASO 9 — Configurar la API leyendo su JSON

> Rutas de código desde la raíz del proyecto. Cambia valores existentes; no declares variables dos veces.

### 1 · Busca las dos URLs en la documentación

**Archivo: `lib/features/home/infrastructure/remote/serie_api.dart`:**

| Valor | Qué representa | TVMaze actual |
|---|---|---|
| `baseUrl` | Dominio | `https://api.tvmaze.com` |
| `seriesPath` | Ruta de inicio sin `/` inicial | `shows` |
| `searchPath` | Ruta de búsqueda sin `/` inicial | `search/shows` |
| `searchParameter` | Nombre antes de `=` en `?q=office` | `q` |

Inicio: `https://api.tvmaze.com/shows`. Búsqueda: `https://api.tvmaze.com/search/shows?q=office`. Si la otra API no tiene búsqueda, quítala; no inventes una URL.

### 2 · Mira la forma de cada respuesta JSON

- `serieListPath`: claves para llegar **al arreglo `[...]`**. Si la respuesta ya es un arreglo, `const []`.
- `serieItemPath`: claves **dentro de cada elemento** para llegar a la serie. Si el elemento ya tiene `id`, `const []`.
- `serieListIsObject`: `false` si encuentras un arreglo. **`true` solo si NO hay arreglo** y cada valor de un objeto es una serie.

Para **búsqueda**, cambia las variables `searchListPath`, `searchItemPath` y `searchListIsObject` en lugar de las `serie...`. **Empezar con `{` NO significa `true`**: los casos B y C comienzan con `{`, pero dentro tienen un arreglo.

**A · Respuesta = lista directa (TVMaze `/shows`)**
```json
[
  {
    "id": 1,
    "name": "Serie Uno"
  },
  {
    "id": 2,
    "name": "Serie Dos"
  }
]
```
```dart
final List<String> serieListPath = const [];
final List<String> serieItemPath = const [];
final bool serieListIsObject = false;
```

**B · Lista dentro de `results`**
```json
{
  "count": 2,
  "results": [
    {
      "id": 1,
      "name": "Serie Uno"
    },
    {
      "id": 2,
      "name": "Serie Dos"
    }
  ]
}
```
```dart
final List<String> serieListPath = const ['results'];
final List<String> serieItemPath = const [];
final bool serieListIsObject = false;
```

**C · Lista en `data` → `items`**
```json
{
  "data": {
    "items": [
      {
        "id": 1,
        "name": "Serie Uno"
      },
      {
        "id": 2,
        "name": "Serie Dos"
      }
    ]
  }
}
```
```dart
final List<String> serieListPath = const ['data', 'items'];
final List<String> serieItemPath = const [];
final bool serieListIsObject = false;
```

**D · Cada elemento envuelve a la serie en `show` (TVMaze búsqueda)**
```json
[
  {
    "score": 0.8,
    "show": {
      "id": 1,
      "name": "Serie Uno"
    }
  },
  {
    "score": 0.7,
    "show": {
      "id": 2,
      "name": "Serie Dos"
    }
  }
]
```
**Esta es la respuesta de BÚSQUEDA**, por eso:
```dart
final List<String> searchListPath = const [];
final List<String> searchItemPath = const ['show'];
final bool searchListIsObject = false;
```
Para `/shows`, conserva los valores `serie...` del caso A.

**E · No hay lista: cada serie está en una clave distinta**
```json
{
  "count": 2,
  "uno": {
    "id": 1,
    "name": "Serie Uno"
  },
  "dos": {
    "id": 2,
    "name": "Serie Dos"
  }
}
```
```dart
final List<String> serieListPath = const [];
final List<String> serieItemPath = const [];
final bool serieListIsObject = true;
```
`true` toma los valores que son objetos (`uno`, `dos`) e ignora `count`, que es un número. Úsalo **solo si todos esos objetos son series**. Si esta forma aparece en búsqueda, cambia `searchListPath`, `searchItemPath` y `searchListIsObject` en vez de `serie...`.

**Si combinas B + D en BÚSQUEDA** (la lista está en `results` y cada elemento en `show`):
```dart
final List<String> searchListPath = const ['results'];
final List<String> searchItemPath = const ['show'];
final bool searchListIsObject = false;
```

### 3 · Lee los atributos de cada serie

**Archivo: `lib/features/home/infrastructure/remote/serie_dto.dart` → `SerieDto.fromJson`.** Busca las claves de **un elemento**. Por ejemplo:
```json
{
  "id": 1,
  "name": "Serie Uno",
  "genres": [
    "Drama",
    "Comedy"
  ]
}
```
```dart
name: json['name'] as String,
genres: List<String>.from((json['genres'] as List?) ?? []),
```
Esto **no cambia `serieListPath`**: el API encuentra el elemento; el DTO lee sus campos. Para un campo `null` o un objeto como `image`, abre [CAMPOS.md](CAMPOS.md). Para listas de objetos, abre [ATRIBUTOS.md](ATRIBUTOS.md).
