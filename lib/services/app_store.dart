import 'package:flutter/foundation.dart';

import '../models/product.dart';
import 'database_service.dart';

class AppStore extends ChangeNotifier {
  List<Product> products = [];
  List<Map<String, Object?>> orders = [];
  final Map<int, int> cart = {}; // id del producto: cantidad
  bool loading = true;
  String? error;

  Future<void> load() async {
    try {
      final db = await DatabaseService.instance.db;
      products = (await db.query('products')).map(Product.fromMap).toList();
      orders = await db.query('orders', orderBy: 'id DESC');
      error = null;
    } catch (_) {
      error = 'No se pudieron cargar los datos.';
    }
    loading = false;
    notifyListeners();
  }

  Future<void> save(Product p) async {
    final db = await DatabaseService.instance.db;
    p.id == null ? await db.insert('products', p.toMap()) : await db.update('products', p.toMap(), where: 'id = ?', whereArgs: [p.id]);
    await load();
  }

  Future<void> delete(int id) async {
    final db = await DatabaseService.instance.db;
    await db.delete('products', where: 'id = ?', whereArgs: [id]);
    cart.remove(id);
    await load();
  }

  Future<void> toggleFavorite(Product p) => save(Product(id: p.id, name: p.name, category: p.category, price: p.price, image: p.image, favorite: !p.favorite));

  void change(int id, int delta) {
    final q = (cart[id] ?? 0) + delta;
    q > 0 ? cart[id] = q : cart.remove(id);
    notifyListeners();
  }

  double get total => products.fold(0, (s, p) => s + p.price * (cart[p.id] ?? 0));

  Future<void> addOrder(String detail, double total, String date) async {
    final db = await DatabaseService.instance.db;
    await db.insert('orders', {'detail': detail, 'total': total, 'date': date});
    cart.clear();
    await load();
  }
}

final appStore = AppStore();
