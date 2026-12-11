import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class AppDatabase {
  Future<Database>? _database;

  Future<Database> get database => _database ??= _openDatabase();

  Future<Database> _openDatabase() async {
    final String path = join(await getDatabasesPath(), 'easy_shop.db');

    return openDatabase(
      path,
      version: 2,
      onCreate: (db, version) async {
        await db.execute('''
          create table favorites (
            id integer primary key,
            image text,
            name text,
            genres text not null default '[]',
            premiered text,
            status text,
            averageRuntime integer,
            summary text,
            language text,
            rating text
          )
        ''');
      },
    );
  }
}
