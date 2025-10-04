import 'package:flutter/material.dart';
import '../models/reservation.dart';
import 'package:intl/intl.dart';


class ReservationProvider with ChangeNotifier {
  final List<Reservation> _reservations = [];
  final Map<String, Set<String>> _occupied = {};


  List<Reservation> get reservations => [..._reservations];
  List<String> getTimeslots() => ['09:00','10:00','11:00','13:00','14:00','15:00','16:00'];


  bool isOccupied(DateTime date, String timeslot) {
    final key = DateFormat('yyyy-MM-dd').format(date);
    return _occupied[key]?.contains(timeslot) ?? false;
  }


  void makeReservation(Reservation r) {
    _reservations.add(r);
    final key = DateFormat('yyyy-MM-dd').format(r.date);
    _occupied.putIfAbsent(key, () => <String>{});
    _occupied[key]!.add(r.timeslot);
    notifyListeners();
  }
}