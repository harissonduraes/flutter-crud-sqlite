import 'package:flutter/foundation.dart';
import 'package:sqflite/sqflite.dart' as sql;

class SQLHelper {
  static Future<void> createTables(sql.Database database) async {
    await database.execute('''CREATE TABLE vendas (
      id INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL,
      produto TEXT,
      cliente TEXT,
      quantidade INTEGER,
      valor INTEGER,
      createdAt TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP)
    ''');
  }

  static Future<sql.Database> db() async {
    return sql.openDatabase(
      'vendas.db',
      version: 2,
      onCreate: (sql.Database database, int version) async {
        await createTables(database);
      },
    );
  }

  static Future<List<Map<String, dynamic>>> getVendas() async {
    final db = await SQLHelper.db();
    return db.query('vendas');
  }

  static Future<List<Map<String, dynamic>>> getVenda(int id) async {
    final db = await SQLHelper.db();
    return db.query('vendas', where: 'id = ?', whereArgs: [id], limit: 1);
  }

  static Future<int> createVenda(String produto, String cliente, int quantidade, int valor) async {
    final db = await SQLHelper.db();

    final data = {
      'produto': produto,
      'cliente': cliente,
      'quantidade': quantidade,
      'valor': valor,
    };

    final id = await db.insert(
      'vendas',
      data,
      conflictAlgorithm: sql.ConflictAlgorithm.replace,
    );

    return id;
  }

  static Future<int> updateVenda(int id, String produto, String cliente, int quantidade, int valor) async {
    final db = await SQLHelper.db();

    final data = {
      'produto': produto,
      'cliente': cliente,
      'quantidade': quantidade,
      'valor': valor,
      'createdAt': DateTime.now().toString()
    };

    final result = await db.update('vendas', data, where: 'id = ?', whereArgs: [id]);

    return result;
  }

  static Future<int> getValorTotal () async {
    final db = await SQLHelper.db();
    final valorTotal = await db.rawQuery('SELECT SUM(valor) as valor FROM "vendas"');

    if(valorTotal.single['valor'] == null){
      return 0;
    }

    return int.parse(valorTotal.first['valor'].toString());
  }

  static Future<int> getQuantidadeTotal () async {
    final db = await SQLHelper.db();
    final quantidadeTotal = await db.rawQuery('SELECT SUM(quantidade) as quantidade FROM "vendas"');

    if(quantidadeTotal.single['quantidade'] == null){
      return 0;
    }

    return int.parse(quantidadeTotal.single['quantidade'].toString());
  }

  static Future<void> deleteVenda(int id) async {
    final db = await SQLHelper.db();
    try {
      await db.delete('vendas', where: 'id = ?', whereArgs: [id]);
    } catch(err) {
      debugPrint("Erro: $err");
    }
  }
}
