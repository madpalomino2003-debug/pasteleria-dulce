import 'package:flutter/material.dart';

import '../components/photo.dart';
import '../main.dart';
import '../services/app_store.dart';
import '../utils/format.dart';

class CatalogTab extends StatefulWidget {
  const CatalogTab({super.key});
  @override
  State<CatalogTab> createState() => _CatalogTabState();
}

class _CatalogTabState extends State<CatalogTab> {
  String category = 'Todas', query = '';

  @override
  Widget build(BuildContext context) {
    final categories = ['Todas', 'Favoritos', ...{for (final p in appStore.products) p.category}];
    final list = appStore.products.where((p) =>
        (category == 'Todas' || (category == 'Favoritos' ? p.favorite : p.category == category)) &&
        p.name.toLowerCase().contains(query.toLowerCase())).toList();
    return Column(children: [
      Padding(
        padding: const EdgeInsets.fromLTRB(16, 4, 16, 8),
        child: TextFormField(initialValue: query, onChanged: (v) => setState(() => query = v), decoration: const InputDecoration(hintText: 'Buscar productos...', prefixIcon: Icon(Icons.search), filled: true, fillColor: lavender)),
      ),
      SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Row(children: [for (final c in categories) Padding(padding: const EdgeInsets.only(right: 8), child: ChoiceChip(label: Text(c), selected: c == category, onSelected: (_) => setState(() => category = c)))]),
      ),
      Expanded(
        child: list.isEmpty
            ? const Center(child: Text('No hay productos aquí.'))
            : GridView.builder(
                padding: const EdgeInsets.all(16),
                gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(maxCrossAxisExtent: 240, mainAxisExtent: 250, crossAxisSpacing: 12, mainAxisSpacing: 12),
                itemCount: list.length,
                itemBuilder: (context, i) {
                  final p = list[i];
                  return Card(
                    color: lavender,
                    margin: EdgeInsets.zero,
                    clipBehavior: Clip.antiAlias,
                    child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                      Expanded(child: photo(p.image)),
                      Padding(padding: const EdgeInsets.fromLTRB(10, 8, 10, 0), child: Text(p.name, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontWeight: FontWeight.bold))),
                      Padding(padding: const EdgeInsets.symmetric(horizontal: 10), child: Text(money(p.price))),
                      Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                        IconButton(tooltip: 'Favorito', color: purple, icon: Icon(p.favorite ? Icons.favorite : Icons.favorite_border), onPressed: () => appStore.toggleFavorite(p)),
                        IconButton.filled(tooltip: 'Agregar al carrito', icon: const Icon(Icons.add_shopping_cart), onPressed: () {
                          appStore.change(p.id!, 1);
                          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('${p.name} agregado')));
                        }),
                      ]),
                    ]),
                  );
                },
              ),
      ),
    ]);
  }
}
