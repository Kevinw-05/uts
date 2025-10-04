import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/service.dart';
import '../providers/cart_provider.dart';


class ServiceDetailPage extends StatefulWidget {
  final Service service;
  const ServiceDetailPage({super.key, required this.service});


  @override
  State<ServiceDetailPage> createState() => _ServiceDetailPageState();
}


class _ServiceDetailPageState extends State<ServiceDetailPage> {
  final Set<String> _selectedOptionIds = {};


  @override
  Widget build(BuildContext context) {
    final options = widget.service.options;
    return Scaffold(
      appBar: AppBar(title: Text(widget.service.title)),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(widget.service.description),
            const SizedBox(height: 12),
            Text('Pilihan tambahan:'),
            ...options.map((o) => CheckboxListTile(
              value: _selectedOptionIds.contains(o.id),
              onChanged: (v) {
                setState(() {
                  if (v == true) _selectedOptionIds.add(o.id);
                  else _selectedOptionIds.remove(o.id);
                });
              },
              title: Text('${o.name} (+Rp ${o.price.toStringAsFixed(0)})'),
            )),
            const Spacer(),
            ElevatedButton(
              onPressed: () {
                final selectedOptions = options
                    .where((o) => _selectedOptionIds.contains(o.id))
                    .toList();
                Provider.of<CartProvider>(context, listen: false)
                    .addToCart(widget.service, selectedOptions);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Ditambahkan ke keranjang')),
                );
                Navigator.pop(context);
              },
              child: const Text('Tambah ke Keranjang'),
            )
          ],
        ),
      ),
    );
  }
}