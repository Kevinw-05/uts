import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/cart_provider.dart';
import 'reservation_page.dart';

class CartPage extends StatelessWidget {
  const CartPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final cart = Provider.of<CartProvider>(context);
    final items = cart.items;
    return Scaffold(
      appBar: AppBar(title: const Text('Keranjang')),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: items.length,
              itemBuilder: (ctx, i) {
                final it = items[i];
                return Card(
                  margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  child: ListTile(
                    title: Text(it.service.title),
                    subtitle: Text('Options: ${it.selectedOptions.map((e) => e.name).join(', ')}'),
                    trailing: Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text('Rp ${it.totalPrice.toStringAsFixed(0)}'),
                        TextButton(onPressed: () => cart.removeFromCart(it.id), child: const Text('Hapus')),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text('Total: Rp ${cart.total.toStringAsFixed(0)}'),
                const SizedBox(height: 8),
                ElevatedButton(
                  onPressed: items.isEmpty ? null : () {
                    Navigator.push(context, MaterialPageRoute(builder: (_) => ReservationPage(cartItems: items)));
                  },
                  child: const Text('Lanjutkan Reservasi'),
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}
