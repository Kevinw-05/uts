import 'cart_item.dart';
import 'package:flutter/foundation.dart';


class Reservation {
  final String id;
  final CartItem cartItem;
  final DateTime date;
  final String timeslot;
  final String customerName;
  final String contact;


  Reservation({
    required this.id,
    required this.cartItem,
    required this.date,
    required this.timeslot,
    required this.customerName,
    required this.contact,
  });
}