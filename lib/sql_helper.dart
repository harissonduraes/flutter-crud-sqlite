import 'package:flutter/foundation.dart';
import 'package:sqflite/sqflite.dart' as sql;

class SQLHelper {
  static Future<void> createTables(sql.Database database) async {
    await database.execute('''CREATE TABLE vendas (
      id INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL,
      produto TEXT,
      cliente TEXT,
      quantidade INTEGER,
      valor REAL,
      createdAt TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
      )'''
    );

    await database.execute('''CREATE TABLE encomendas (
      id INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL,
      produto TEXT,
      cliente TEXT,
      quantidade INTEGER,
      valor REAL,
      createdAt TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
      )'''
    );

    await database.execute('''CREATE TABLE compras (
      id INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL,
      produto TEXT,
      quantidade INTEGER,
      valor REAL,
      createdAt TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
      )'''
    );
  }

  static Future<sql.Database> db() async {
    return sql.openDatabase(
      'vendas.db',
      version: 4,
      onCreate: (sql.Database database, int version) async {
        await createTables(database);
      },
    );
  }

  static Future<List<Map<String, dynamic>>> getVendas() async {
    final db = await SQLHelper.db();
    return db.query('vendas');
  }

  static Future<List<Map<String, dynamic>>> getEncomendas() async {
    final db = await SQLHelper.db();
    return db.query('encomendas');
  }

  static Future<List<Map<String, dynamic>>> getCompras() async {
    final db = await SQLHelper.db();
    return db.query('compras');
  }

  static Future<List<Map<String, dynamic>>> getVenda(int id) async {
    final db = await SQLHelper.db();
    return db.query('vendas', where: 'id = ?', whereArgs: [id], limit: 1);
  }

  static Future<List<Map<String, dynamic>>> getEncomenda(int id) async {
    final db = await SQLHelper.db();
    return db.query('encomendas', where: 'id = ?', whereArgs: [id], limit: 1);
  }

  static Future<List<Map<String, dynamic>>> getCompra(int id) async {
    final db = await SQLHelper.db();
    return db.query('compras', where: 'id = ?', whereArgs: [id], limit: 1);
  }

  static Future<double> getValorTotalVendas () async {
    final db = await SQLHelper.db();
    final valorTotal = await db.rawQuery('SELECT SUM(valor) as valor FROM "vendas"');

    if(valorTotal.single['valor'] == null){
      return 0;
    }
    return double.parse(valorTotal.first['valor'].toString());
  }

  static Future<double> getValorTotalEncomendas() async {
    final db = await SQLHelper.db();
    final valorTotal = await db.rawQuery('SELECT SUM(valor) as valor FROM "encomendas"');

    if(valorTotal.single['valor'] == null){
      return 0;
    }
    return double.parse(valorTotal.first['valor'].toString());
  }

  static Future<double> getValorTotalCompras() async {
    final db = await SQLHelper.db();
    final valorTotal = await db.rawQuery('SELECT SUM(valor) as valor FROM "compras"');

    if(valorTotal.single['valor'] == null){
      return 0;
    }
    return double.parse(valorTotal.first['valor'].toString());
  }

  static Future<int> getQuantidadeTotalVendas() async {
    final db = await SQLHelper.db();
    final quantidadeTotal = await db.rawQuery('SELECT SUM(quantidade) as quantidade FROM "vendas"');

    if(quantidadeTotal.single['quantidade'] == null){
      return 0;
    }
    return int.parse(quantidadeTotal.single['quantidade'].toString());
  }

  static Future<int> getQuantidadeTotalEncomendas() async {
    final db = await SQLHelper.db();
    final quantidadeTotal = await db.rawQuery('SELECT SUM(quantidade) as quantidade FROM "encomendas"');

    if(quantidadeTotal.single['quantidade'] == null){
      return 0;
    }
    return int.parse(quantidadeTotal.single['quantidade'].toString());
  }

  static Future<int> getQuantidadeTotalCompras() async {
    final db = await SQLHelper.db();
    final quantidadeTotal = await db.rawQuery('SELECT SUM(quantidade) as quantidade FROM "compras"');

    if(quantidadeTotal.single['quantidade'] == null){
      return 0;
    }
    return int.parse(quantidadeTotal.single['quantidade'].toString());
  }

  static Future<int> createVenda(String produto, String cliente, int quantidade, double valor) async {
    final db = await SQLHelper.db();

    final data = {
      'produto': produto,
      'cliente': cliente,
      'quantidade': quantidade,
      'valor': valor
    };

    return await db.insert(
      'vendas',
      data,
      conflictAlgorithm: sql.ConflictAlgorithm.replace
    );
  }

  static Future<int> createEncomenda(String produto, String cliente, int quantidade, double valor) async {
    final db = await SQLHelper.db();

    final data = {
      'produto': produto,
      'cliente': cliente,
      'quantidade': quantidade,
      'valor': valor
    };

    return await db.insert(
      'encomendas',
      data,
      conflictAlgorithm: sql.ConflictAlgorithm.replace
    );
  }

  static Future<int> createCompra(String produto, int quantidade, double valor) async {
    final db = await SQLHelper.db();

    final data = {
      'produto': produto,
      'quantidade': quantidade,
      'valor': valor
    };

    return await db.insert(
        'compras',
        data,
        conflictAlgorithm: sql.ConflictAlgorithm.replace
    );
  }

  static Future<int> updateVenda(int id, String produto, String cliente, int quantidade, double valor) async {
    final db = await SQLHelper.db();

    final data = {
      'produto': produto,
      'cliente': cliente,
      'quantidade': quantidade,
      'valor': valor,
      'createdAt': DateTime.now().toString()
    };

    return await db.update('vendas', data, where: 'id = ?', whereArgs: [id]);
  }

  static Future<int> updateEncomenda(int id, String produto, String cliente, int quantidade, double valor) async {
    final db = await SQLHelper.db();

    final data = {
      'produto': produto,
      'cliente': cliente,
      'quantidade': quantidade,
      'valor': valor,
      'createdAt': DateTime.now().toString()
    };

    return await db.update('encomendas', data, where: 'id = ?', whereArgs: [id]);
  }

  static Future<int> updateCompra(int id, String produto, int quantidade, double valor) async {
    final db = await SQLHelper.db();

    final data = {
      'produto': produto,
      'quantidade': quantidade,
      'valor': valor
    };

    return await db.update('compras', data, where: 'id = ?', whereArgs: [id]);
  }

  static Future<void> deleteVenda(int id) async {
    final db = await SQLHelper.db();
    try {
      await db.delete('vendas', where: 'id = ?', whereArgs: [id]);
    } catch(err) {
      debugPrint("Erro: $err");
    }
  }

  static Future<void> deleteEncomenda(int id) async {
    final db = await SQLHelper.db();
    try {
      await db.delete('encomendas', where: 'id = ?', whereArgs: [id]);
    } catch (err) {
      debugPrint("Error: $err");
    }
  }

  static Future<void> deleteCompra(int id) async {
    final db = await SQLHelper.db();
    try {
      await db.delete('compras', where: 'id = ?', whereArgs: [id]);
    } catch (err){
      debugPrint("Erro: $err");
    }
  }
}