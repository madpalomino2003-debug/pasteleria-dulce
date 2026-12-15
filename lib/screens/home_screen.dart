import 'package:flutter/material.dart';

import '../services/app_store.dart';
import 'cart_tab.dart';
import 'catalog_tab.dart';
import 'orders_tab.dart';
import 'products_tab.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _index = 0;
  static const _items = [
    (Icons.cake_outlined, 'Catálogo'),
    (Icons.shopping_cart_outlined, 'Carrito'),
    (Icons.receipt_long_outlined, 'Pedidos'),
    (Icons.edit_outlined, 'Productos'),
  ];

  @override
  Widget build(BuildContext context) => ListenableBuilder(
        listenable: appStore,
        builder: (context, _) {
          final wide = MediaQuery.sizeOf(context).width >= 720;
          final body = appStore.loading
              ? const Center(child: CircularProgressIndicator())
              : appStore.error != null
                  ? Center(child: TextButton(onPressed: appStore.load, child: Text('${appStore.error} Reintentar')))
                  : [const CatalogTab(), const CartTab(), const OrdersTab(), const ProductsTab()][_index];
          void go(int i) => setState(() => _index = i);
          return Scaffold(
            appBar: AppBar(title: Text(_index == 0 ? 'Dulcé Pastelería' : _items[_index].$2)),
            body: wide
                ? Row(children: [
                    NavigationRail(selectedIndex: _index, onDestinationSelected: go, labelType: NavigationRailLabelType.all, destinations: [for (final i in _items) NavigationRailDestination(icon: Icon(i.$1), label: Text(i.$2))]),
                    Expanded(child: body),
                  ])
                : body,
            bottomNavigationBar: wide ? null : NavigationBar(selectedIndex: _index, onDestinationSelected: go, destinations: [for (final i in _items) NavigationDestination(icon: Icon(i.$1), label: i.$2)]),
          );
        },
      );
}
