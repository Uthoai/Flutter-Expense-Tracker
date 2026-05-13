import 'package:expense_tracker/models/transaction_model.dart';
import 'package:path/path.dart' as path;
import 'package:sqflite/sqflite.dart';

class TransactionDatabase {
  static const String tableName = 'transactions';

  static Database? _database;

  static Future<Database> getDatabase() async {
    if (_database != null) return _database!;

    _database = await openDatabase(
      path.join(await getDatabasesPath(), tableName),

      onCreate: (db, version) {
        return db.execute(
          'CREATE TABLE transactions(id INTEGER PRIMARY KEY, category TEXT, categoryItem TEXT, amount REAL, description TEXT, date TEXT, time TEXT)',
        );
      },

      version: 1,
    );
    return _database!;
  }

  static Future<void> insertTransaction(TransactionModel transaction) async {
    final database = await getDatabase();

    database.insert(
      tableName,
      transaction.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  static Future<List<TransactionModel>> getAllTransactions() async {
    final database = await getDatabase();

    final List<Map<String, dynamic>> maps = await database.query(tableName);
    return List.generate(maps.length, (i) => TransactionModel.fromMap(maps[i]));
  }

  static Future<void> updateTransaction(TransactionModel transaction) async {
    final database = await getDatabase();
    await database.update(
      tableName,
      transaction.toMap(),
      where: 'id = ?',
      whereArgs: [transaction.id],
    );
  }

  static Future<void> deleteTransaction(int id) async {
    final database = await getDatabase();
    await database.delete(
      tableName,
      where: 'id = ?',
      whereArgs: [id],
    );
  }

}
