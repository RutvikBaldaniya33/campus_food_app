import 'menu_item.dart';

enum OrderStatus { placed, preparing, ready, completed }

class Order {
  final List<MenuItem> items;
  final double totalPrice;
  final OrderStatus status;
  final DateTime date;

  Order({
    required this.items,
    required this.totalPrice,
    required this.status,
    required this.date,
  });
}
