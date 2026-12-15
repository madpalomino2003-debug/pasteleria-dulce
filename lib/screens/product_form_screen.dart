import 'package:flutter/material.dart';

import '../models/product.dart';
import '../services/app_store.dart';

class ProductFormScreen extends StatefulWidget {
  final Product? product;
  const ProductFormScreen({super.key, this.product});
  @override
  State<ProductFormScreen> createState() => _ProductFormState();
}

class _ProductFormState extends State<ProductFormScreen> {
  final form = GlobalKey<FormState>();
  late String name = widget.product?.name ?? '';
  late String category = widget.product?.category ?? 'Tortas';
  late String price = widget.product?.price.toString() ?? '';
  late String image = widget.product?.image ?? 'https://loremflickr.com/500/500/cake?lock=${DateTime.now().second}';

  Widget field(String label, String value, ValueChanged<String> set, [String? Function(String)? check]) => TextFormField(
      initialValue: value,
      decoration: InputDecoration(labelText: label),
      onChanged: set,
      validator: (v) => (v ?? '').trim().isEmpty ? 'Completa este campo' : check?.call(v!));

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: Text(widget.product == null ? 'Nuevo producto' : 'Editar producto')),
        body: Form(
          key: form,
          child: ListView(padding: const EdgeInsets.all(16), children: [
            field('Nombre', name, (v) => name = v),
            field('Categoría', category, (v) => category = v),
            field('Precio (S/)', price, (v) => price = v, (v) => (double.tryParse(v) ?? 0) > 0 ? null : 'Precio no válido'),
            field('Enlace de la foto', image, (v) => image = v),
            const SizedBox(height: 16),
            FilledButton(
              onPressed: () async {
                if (!form.currentState!.validate()) return;
                await appStore.save(Product(id: widget.product?.id, name: name.trim(), category: category.trim(), price: double.parse(price), image: image.trim(), favorite: widget.product?.favorite ?? false));
                if (context.mounted) Navigator.pop(context);
              },
              child: const Text('Guardar'),
            ),
          ]),
        ),
      );
}
