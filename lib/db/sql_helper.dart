import 'package:sqflite/sqflite.dart' as sql;

class SQLHelper {
  static Future<void> createTables(sql.Database database) async {
    await database.execute('''CREATE TABLE venda (
      id INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL,
      produto TEXT,
      cliente TEXT,
      quantidade INTEGER,
      valor REAL,
      pago INTEGER DEFAULT 0,
      createdAt TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
      )''');

    await database.execute('''CREATE TABLE encomenda (
      id INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL,
      produto TEXT,
      cliente TEXT,
      quantidade INTEGER,
      valor REAL,
      pago INTEGER DEFAULT 0,
      createdAt TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
      )''');

    await database.execute('''CREATE TABLE compra (
      id INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL,
      produto TEXT,
      cliente TEXT,
      quantidade INTEGER,
      valor REAL,
      createdAt TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
      )''');
  }

  static Future<sql.Database> db() async {
    return sql.openDatabase(
      'bolos.db',
      version: 1,
      onCreate: (sql.Database database, int version) async {
        await createTables(database);
      },
    );
  }
}
