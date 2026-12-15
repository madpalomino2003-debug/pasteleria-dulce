import 'package:flutter/material.dart';

import '../components/photo.dart';
import '../models/product.dart';
import '../services/app_store.dart';
import '../utils/format.dart';
import 'product_form_screen.dart';

class ProductsTab extends StatelessWidget {
  const ProductsTab({super.key});
  void open(BuildContext c, [Product? p]) => Navigator.push(c, MaterialPageRoute(builder: (_) => ProductFormScreen(product: p)));

  @override
  Widget build(BuildContext context) => ListView(padding: const EdgeInsets.all(8), children: [
        FilledButton.icon(onPressed: () => open(context), icon: const Icon(Icons.add), label: const Text('Nuevo producto')),
        for (final p in appStore.products)
          ListTile(
            leading: SizedBox(width: 52, height: 52, child: photo(p.image)),
            title: Text(p.name),
            subtitle: Text('${p.category} · ${money(p.price)}'),
            onTap: () => open(context, p),
            trailing: IconButton(tooltip: 'Eliminar', icon: const Icon(Icons.delete_outline), onPressed: () => appStore.delete(p.id!)),
          ),
      ]);
}
