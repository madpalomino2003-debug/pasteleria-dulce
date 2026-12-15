import 'package:flutter/material.dart';

import '../services/app_store.dart';
import '../utils/format.dart';

class OrdersTab extends StatelessWidget {
  const OrdersTab({super.key});
  @override
  Widget build(BuildContext context) => appStore.orders.isEmpty
      ? const Center(child: Text('Aún no hay pedidos.'))
      : ListView(children: [
          for (final o in appStore.orders)
            ListTile(title: Text('Pedido #${o['id']} · ${money(o['total'] as num)}'), subtitle: Text('Entrega: ${o['date']}\n${o['detail']}')),
        ]);
}
