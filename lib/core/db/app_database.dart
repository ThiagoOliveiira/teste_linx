import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';
import 'package:sqflite/sqflite.dart';

class AppDatabase {
  static const _dbName = 'linx_db.db';
  static const _dbVersion = 1;

  static AppDatabase? _instance;

  final Database database;

  AppDatabase._(this.database);

  static Future<AppDatabase> getInstance() async {
    if (_instance == null) {
      final dir = await getApplicationDocumentsDirectory();
      final path = join(dir.path, _dbName);

      final db = await openDatabase(
        path,
        version: _dbVersion,
        onCreate: (db, version) async {
          await db.execute('''
            CREATE TABLE customers (
              id INTEGER PRIMARY KEY AUTOINCREMENT,
              name TEXT NOT NULL,
              cep TEXT NOT NULL,
              street TEXT NOT NULL,
              neighborhood TEXT NOT NULL,
              city TEXT NOT NULL,
              state TEXT NOT NULL
            )
          ''');

          await db.execute('''
            CREATE TABLE IF NOT EXISTS cep_cache (
              cep TEXT PRIMARY KEY,
              updated_at INTEGER NOT NULL
            )
          ''');

          await db.execute('CREATE INDEX IF NOT EXISTS idx_cep_cache_updated_at ON cep_cache(updated_at DESC);');
        },
        onUpgrade: (db, oldVersion, newVersion) async {},
      );

      _instance = AppDatabase._(db);
    }

    return _instance!;
  }
}
