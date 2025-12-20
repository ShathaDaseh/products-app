import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'package:products_app/product.dart';

class DatabaseHelper {
  static const _databaseName = 'products.db';
  static const _databaseVersion = 1;
  static const table = 'products';

  static const columnId = 'id';
  static const columnName = 'name';
  static const columnQuantity = 'quantity';
  static const columnPrice = 'price';

  DatabaseHelper._privateConstructor();
  static final DatabaseHelper instance = DatabaseHelper._privateConstructor();

  static Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  _initDatabase() async {
    String path = join(await getDatabasesPath(), _databaseName);
    return await openDatabase(path,
        version: _databaseVersion, onCreate: _onCreate);
  }

  Future _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE $table (
        $columnId INTEGER PRIMARY KEY AUTOINCREMENT,
        $columnName TEXT NOT NULL,
        $columnQuantity INTEGER NOT NULL,
        $columnPrice REAL NOT NULL
      )
    ''');
  }

  Future<int> insert(Product product) async {
    Database db = await instance.database;
    Map<String, dynamic> row = {
      columnName: product.name,
      columnQuantity: product.quantity,
      columnPrice: product.price,
    };
    return await db.insert(table, row);
  }

  Future<List<Product>> queryAllRows() async {
    Database db = await instance.database;
    final List<Map<String, dynamic>> maps = await db.query(table);
    return List.generate(maps.length, (i) {
      return Product(
        id: maps[i][columnId],
        name: maps[i][columnName],
        quantity: maps[i][columnQuantity],
        price: maps[i][columnPrice],
      );
    });
  }

  Future<int> update(Product product) async {
    Database db = await instance.database;
    Map<String, dynamic> row = {
      columnName: product.name,
      columnQuantity: product.quantity,
      columnPrice: product.price,
    };
    return await db.update(table, row, where: '$columnId = ?', whereArgs: [product.id]);
  }

  Future<int> delete(int id) async {
    Database db = await instance.database;
    return await db.delete(table, where: '$columnId = ?', whereArgs: [id]);
  }

  Future<int> deleteAll() async {
    Database db = await instance.database;
    return await db.delete(table);
  }
}
