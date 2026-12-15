import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

import '../models/product.dart';

class DatabaseService {
  DatabaseService._();
  static final instance = DatabaseService._();
  Database? _db;
  Future<Database> get db async => _db ??= await _open();

  Future<Database> _open() async => openDatabase(
        join(await getDatabasesPath(), 'dulce.db'),
        version: 1,
        onCreate: (db, v) async {
          await db.execute('CREATE TABLE products(id INTEGER PRIMARY KEY AUTOINCREMENT, name TEXT NOT NULL, category TEXT NOT NULL, price REAL NOT NULL, image TEXT NOT NULL, favorite INTEGER NOT NULL DEFAULT 0)');
          await db.execute('CREATE TABLE orders(id INTEGER PRIMARY KEY AUTOINCREMENT, detail TEXT NOT NULL, total REAL NOT NULL, date TEXT NOT NULL)');
          const samples = [
            ('Torta de Chocolate', 'Tortas', 65.0, 'chocolate,cake'),
            ('Torta de Fresa', 'Tortas', 65.0, 'strawberry,cake'),
            ('Torta de Vainilla', 'Tortas', 60.0, 'cake'),
            ('Cupcakes Deluxe', 'Cupcakes', 25.0, 'cupcake'),
            ('Cheesecake', 'Postres', 45.0, 'cheesecake'),
            ('Galletas Decoradas', 'Galletas', 18.0, 'cookies'),
            ('Bocaditos Surtidos', 'Bocaditos', 35.0, 'pastry'),
          ];
          for (final (i, s) in samples.indexed) {
            await db.insert('products', Product(name: s.$1, category: s.$2, price: s.$3, image: 'https://loremflickr.com/500/500/${s.$4}?lock=${i + 1}').toMap());
          }
        },
      );
}
