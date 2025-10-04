import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/service_provider.dart';
import 'service_detail_page.dart';
import 'cart_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final services = Provider.of<ServiceProvider>(context).services;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Reservasi Layanan'),
        actions: [
          IconButton(
            icon: const Icon(Icons.shopping_cart),
            onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const CartPage())),
          )
        ],
      ),
      body: ListView.builder(
        itemCount: services.length,
        itemBuilder: (ctx, i) {
          final s = services[i];
          return ListTile(
            title: Text(s.title),
            subtitle: Text(s.description),
            trailing: Text('Rp ${s.basePrice.toStringAsFixed(0)}'),
            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => ServiceDetailPage(service: s))),
          );
        },
      ),
    );
  }
}
