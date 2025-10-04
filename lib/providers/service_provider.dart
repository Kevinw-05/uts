import 'package:flutter/material.dart';
import '../models/service.dart';


class ServiceProvider with ChangeNotifier {
  final List<Service> _services = [
    Service(
      id: 's1',
      title: 'Haircut',
      description: 'Basic haircut with stylist.',
      basePrice: 100.0,
      options: [
        ServiceOption(id: 'o1', name: 'Wash', price: 15.0),
        ServiceOption(id: 'o2', name: 'Styling', price: 25.0),
      ],
    ),
    Service(
      id: 's2',
      title: 'Manicure',
      description: 'Hand & nail care.',
      basePrice: 80.0,
      options: [ServiceOption(id: 'o3', name: 'Gel', price: 20.0)],
    ),
    Service(
      id: 's3',
      title: 'Yoga Class',
      description: 'Group yoga session (60 mins).',
      basePrice: 50.0,
      options: [ServiceOption(id: 'o4', name: 'Mat Rental', price: 5.0)],
    ),
  ];


  List<Service> get services => [..._services];
}