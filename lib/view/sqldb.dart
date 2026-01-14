import 'package:shopping_list/model/product.dart';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class Sqldb {
  static Database? _db;

  Future<Database> get db async {
    if (_db != null) return _db!;
    _db = await _initDb();
    return _db!;
  }

  Future<Database> _initDb() async {
    String databasePath = await getDatabasesPath();
    String path = join(databasePath, 'product.db');

    Database mydb = await openDatabase(
      path,
      version: 1,
      onCreate: _onCreate,
    );

    return mydb;
  }

  Future<void> _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE products(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT NOT NULL,
        quantity INTEGER NOT NULL
      )
    ''');
    print("Database created!");
  }

  /// إضافة منتج
  Future<int> insert(Product p) async {
    Database mydb = await db; // دايمًا non-null
    return await mydb.insert('products', p.toMap());
  }

  Future<List<Product>> getAll() async {
    Database mydb = await db;
    final response = await mydb.query('products');
    return response.map((e) => Product.fromMap(e)).toList();
  }

  Future<int> delete(int id) async {
    Database mydb = await db;
    return await mydb.delete('products', where: 'id=?', whereArgs: [id]);
  }
}
