import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../services/app_store.dart';
import '../services/holiday_service.dart';
import '../utils/format.dart';

class CartTab extends StatefulWidget {
  const CartTab({super.key});
  @override
  State<CartTab> createState() => _CartTabState();
}

class _CartTabState extends State<CartTab> {
  String name = '', notes = '';

  void say(String t) => ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(t)));

  Future<void> send() async {
    if (name.trim().isEmpty) return say('Escribe tu nombre.');
    final now = DateTime.now();
    final date = await showDatePicker(context: context, helpText: 'Fecha de entrega', initialDate: now.add(const Duration(days: 2)), firstDate: now, lastDate: now.add(const Duration(days: 365)));
    if (date == null) return;
    final holiday = await holidayName(date);
    final items = appStore.products.where((p) => appStore.cart.containsKey(p.id)).map((p) => '- ${appStore.cart[p.id]} x ${p.name}: ${money(p.price * appStore.cart[p.id]!)}').join('\n');
    final total = appStore.total;
    final message = 'Hola DULCÉ, quiero hacer un pedido.\nCliente: ${name.trim()}\n$items\nTotal estimado: ${money(total)}\nEntrega: ${day(date)}${holiday == null ? '' : ' (feriado: $holiday)'}${notes.trim().isEmpty ? '' : '\nObservaciones: ${notes.trim()}'}';
    var ok = false;
    try {
      ok = await launchUrl(Uri.parse('https://wa.me/51907469001?text=${Uri.encodeComponent(message)}'), mode: LaunchMode.externalApplication);
    } catch (_) {}
    if (ok) {
      await appStore.addOrder(items, total, day(date));
    } else if (mounted) {
      say('No se pudo abrir WhatsApp.');
    }
  }

  @override
  Widget build(BuildContext context) {
    if (appStore.cart.isEmpty) return const Center(child: Text('Tu carrito está vacío.'));
    return ListView(padding: const EdgeInsets.all(16), children: [
      for (final p in appStore.products.where((p) => appStore.cart.containsKey(p.id)))
        ListTile(
          contentPadding: EdgeInsets.zero,
          title: Text(p.name),
          subtitle: Text(money(p.price * appStore.cart[p.id]!)),
          trailing: Row(mainAxisSize: MainAxisSize.min, children: [
            IconButton(icon: const Icon(Icons.remove_circle_outline), onPressed: () => appStore.change(p.id!, -1)),
            Text('${appStore.cart[p.id]}'),
            IconButton(icon: const Icon(Icons.add_circle_outline), onPressed: () => appStore.change(p.id!, 1)),
          ]),
        ),
      Text('Total: ${money(appStore.total)}', style: Theme.of(context).textTheme.titleLarge),
      TextFormField(initialValue: name, onChanged: (v) => name = v, decoration: const InputDecoration(labelText: 'Tu nombre')),
      TextFormField(initialValue: notes, onChanged: (v) => notes = v, decoration: const InputDecoration(labelText: 'Sabor, tamaño u observaciones')),
      const SizedBox(height: 16),
      FilledButton.icon(onPressed: send, icon: const Icon(Icons.send), label: const Text('Enviar pedido por WhatsApp')),
    ]);
  }
}
