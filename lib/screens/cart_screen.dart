import 'package:flutter/material.dart';
import '../models/menu_item.dart';

class CartScreen extends StatelessWidget {
  final List<MenuItem> cartItems;
  final double walletBalance;
  CartScreen({Key? key, required this.cartItems, this.walletBalance = 100.0})
    : super(key: key);

  double get totalPrice =>
      cartItems.fold(0, (sum, item) => sum + item.price - item.discount);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Your Cart')),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFFF7043), Color(0xFFFFC107)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Column(
          children: [
            ListTile(
              title: const Text(
                'Wallet Balance',
                style: TextStyle(color: Colors.red),
              ),
              trailing: Text(
                '₹${walletBalance.toStringAsFixed(2)}',
                style: const TextStyle(color: Colors.brown),
              ),
            ),
            Expanded(
              child: ListView.builder(
                itemCount: cartItems.length,
                itemBuilder: (context, index) {
                  final item = cartItems[index];
                  return ListTile(
                    title: Text(
                      item.name,
                      style: const TextStyle(color: Colors.red),
                    ),
                    subtitle: Text(
                      '₹${item.price}',
                      style: const TextStyle(color: Colors.brown),
                    ),
                    trailing: item.discount > 0
                        ? Text(
                            'Discount: ₹${item.discount}',
                            style: const TextStyle(color: Colors.green),
                          )
                        : null,
                  );
                },
              ),
            ),
            ListTile(
              title: const Text('Total', style: TextStyle(color: Colors.red)),
              trailing: Text(
                '₹${totalPrice.toStringAsFixed(2)}',
                style: const TextStyle(color: Colors.brown),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: ElevatedButton(
                onPressed: () {
                  Navigator.pushNamed(context, '/order_tracking');
                },
                child: const Text('Place Order'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
