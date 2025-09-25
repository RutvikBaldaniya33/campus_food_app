import 'order.dart';

class UserProfile {
  final String name;
  final double walletBalance;
  final List<Order> pastOrders;

  UserProfile({
    required this.name,
    required this.walletBalance,
    required this.pastOrders,
  });
}
