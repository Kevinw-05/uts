import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/cart_item.dart';
import '../models/reservation.dart';
import '../providers/reservation_provider.dart';
import 'payment_page.dart';
import 'package:intl/intl.dart';

class ReservationPage extends StatefulWidget {
  final List<CartItem> cartItems;
  const ReservationPage({Key? key, required this.cartItems}) : super(key: key);

  @override
  State<ReservationPage> createState() => _ReservationPageState();
}

class _ReservationPageState extends State<ReservationPage> {
  DateTime _selectedDate = DateTime.now();
  String? _selectedTimeslot;
  final _nameCtrl = TextEditingController();
  final _contactCtrl = TextEditingController();

  @override
  void dispose() {
    _nameCtrl.dispose();
    _contactCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final rProv = Provider.of<ReservationProvider>(context);
    final timeslots = rProv.getTimeslots();

    return Scaffold(
      appBar: AppBar(title: const Text('Reservasi')),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          children: [
            ListTile(
              title: const Text('Pilih Tanggal'),
              subtitle: Text(DateFormat('yyyy-MM-dd').format(_selectedDate)),
              trailing: const Icon(Icons.calendar_today),
              onTap: () async {
                final d = await showDatePicker(
                  context: context,
                  initialDate: _selectedDate,
                  firstDate: DateTime.now(),
                  lastDate: DateTime.now().add(const Duration(days: 365)),
                );
                if (d != null) setState(() => _selectedDate = d);
              },
            ),
            const SizedBox(height: 8),
            const Align(alignment: Alignment.centerLeft, child: Text('Pilih Jam')),
            Wrap(
              spacing: 8,
              children: timeslots.map((t) {
                final occupied = rProv.isOccupied(_selectedDate, t);
                final selected = _selectedTimeslot == t;
                return ChoiceChip(
                  label: Text(t),
                  selected: selected,
                  onSelected: occupied ? null : (v) {
                    setState(() => _selectedTimeslot = v ? t : null);
                  },
                );
              }).toList(),
            ),
            TextField(controller: _nameCtrl, decoration: const InputDecoration(labelText: 'Nama')),
            TextField(controller: _contactCtrl, decoration: const InputDecoration(labelText: 'No. Kontak')),
            const Spacer(),
            ElevatedButton(
              onPressed: _selectedTimeslot == null || _nameCtrl.text.isEmpty ? null : () {
                final cartItem = widget.cartItems.first;
                final res = Reservation(
                  id: 'r-${DateTime.now().millisecondsSinceEpoch}',
                  cartItem: cartItem,
                  date: _selectedDate,
                  timeslot: _selectedTimeslot!,
                  customerName: _nameCtrl.text,
                  contact: _contactCtrl.text,
                );
                rProv.makeReservation(res);
                Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => PaymentPage(reservation: res)));
              },
              child: const Text('Konfirmasi & Bayar'),
            )
          ],
        ),
      ),
    );
  }
}
