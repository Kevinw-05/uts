import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/reservation.dart';
import '../providers/cart_provider.dart';
import 'package:intl/intl.dart';

class PaymentPage extends StatelessWidget {
  final Reservation reservation;
  const PaymentPage({Key? key, required this.reservation}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final price = reservation.cartItem.totalPrice;
    return Scaffold(
      appBar: AppBar(title: const Text('Pembayaran')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Pelanggan: ${reservation.customerName}'),
            Text('Layanan: ${reservation.cartItem.service.title}'),
            Text('Tanggal: ${DateFormat('yyyy-MM-dd').format(reservation.date)}'),
            Text('Jam: ${reservation.timeslot}'),
            const SizedBox(height: 12),
            Text('Total yang harus dibayar: Rp ${price.toStringAsFixed(0)}'),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                showDialog(
                  context: context,
                  builder: (_) => AlertDialog(
                    title: const Text('Pembayaran Berhasil'),
                    content: const Text('Terima kasih, reservasi Anda telah dibuat.'),
                    actions: [
                      TextButton(
                        onPressed: () {
                          Provider.of<CartProvider>(context, listen: false).clear();
                          Navigator.of(context).popUntil((route) => route.isFirst);
                        },
                        child: const Text('Selesai'),
                      )
                    ],
                  ),
                );
              },
              child: const Text('Bayar (Mock)'),
            ),
          ],
        ),
      ),
    );
  }
}
