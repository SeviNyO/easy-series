import 'dart:convert';
import 'dart:io';

import 'package:easy_shop/features/home/infrastructure/remote/serie_dto.dart';
import 'package:http/http.dart' as http;

class SerieApi {
  // CASO URL: escribe las rutas sin / inicial.
  final String baseUrl = 'https://api.tvmaze.com';
  final String seriesPath = 'shows';
  final String searchPath = 'search/shows';
  final String searchParameter = 'q';

  // CASO A: respuesta [{"id":1},{"id":2}] → lista const [].
  // CASO B: {"count":2,"results":[{"id":1},{"id":2}]} → ['results'].
  // CASO C: {"data":{"items":[{"id":1},{"id":2}]}} → ['data','items'].
  // En búsqueda cambia searchListPath; en inicio cambia serieListPath.
  final List<String> serieListPath = const [];
  final List<String> searchListPath = const [];

  // CASO D (TVMaze): [{"show":{"id":1}},{"show":{"id":2}}] → ['show'].
  // Si cada elemento YA tiene id, usa const [].
  final List<String> serieItemPath = const [];
  final List<String> searchItemPath = const ['show'];

  // CASO E: {"count":2,"uno":{"id":1},"dos":{"id":2}} → true.
  // En otros casos deja false; solo se usa si NO existe una lista.
  final bool serieListIsObject = false;
  final bool searchListIsObject = false;

  Future<List<SerieDto>> getSeries() {
    final Uri uri = Uri.parse('$baseUrl/$seriesPath');
    return _getSeries(uri);
  }

  Future<List<SerieDto>> searchSeries(String query) {
    final Uri uri = Uri.parse('$baseUrl/$searchPath')
        .replace(queryParameters: {searchParameter: query});
    return _getSeries(uri, isSearch: true);
  }

  Future<List<SerieDto>> _getSeries(Uri uri, {bool isSearch = false}) async {
    final items = await _getList(
      uri,
      isSearch ? searchListPath : serieListPath,
      itemPath: isSearch ? searchItemPath : serieItemPath,
      listIsObject: isSearch ? searchListIsObject : serieListIsObject,
    );
    return items.map(SerieDto.fromJson).toList();
  }

  Future<List<Map<String, dynamic>>> _getList(
    Uri uri,
    List<String> listPath, {
    List<String> itemPath = const [],
    bool listIsObject = false,
  }) async {
    final http.Response response = await http.get(uri);
    if (response.statusCode != HttpStatus.ok) {
      throw Exception('HTTP ${response.statusCode} while loading $uri');
    }

    Object? value = jsonDecode(response.body);
    for (final key in listPath) {
      if (value is! Map<String, dynamic>) {
        throw FormatException('Expected an object before "$key" at $uri');
      }
      value = value[key];
    }
    final List items;
    if (value is List) {
      items = value;
    } else if (listIsObject && value is Map<String, dynamic>) {
      items = value.values.whereType<Map<String, dynamic>>().toList();
    } else {
      throw FormatException('Expected a list at $uri (path: $listPath)');
    }
    return items.map((item) {
      if (item is! Map<String, dynamic>) {
        throw FormatException('Expected an object in the list at $uri');
      }
      Object? entry = item;
      for (final key in itemPath) {
        if (entry is! Map<String, dynamic>) {
          throw FormatException('Expected an object before "$key" at $uri');
        }
        entry = entry[key];
      }
      if (entry is! Map<String, dynamic>) {
        throw FormatException('Expected an object at $uri (item: $itemPath)');
      }
      return entry;
    }).toList();
  }
}
