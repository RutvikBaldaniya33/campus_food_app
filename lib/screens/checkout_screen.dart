import 'package:flutter/material.dart';

class CheckoutScreen extends StatefulWidget {
  final List<Map<String, dynamic>> cartItems;
  final double walletBalance;
  CheckoutScreen({
    Key? key,
    required this.cartItems,
    required this.walletBalance,
  }) : super(key: key);

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  bool payWithWallet = true;

  double get subtotal => widget.cartItems.fold(
    0,
    (sum, item) => sum + item['price'] * (item['quantity'] ?? 1),
  );
  double get discount => payWithWallet ? 15.0 : 0.0;
  double get total => subtotal - discount;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Checkout')),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Cart Summary',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 12),
            Expanded(
              child: ListView.separated(
                itemCount: widget.cartItems.length,
                separatorBuilder: (_, __) => SizedBox(height: 10),
                itemBuilder: (context, index) {
                  final item = widget.cartItems[index];
                  return ListTile(
                    title: Text(item['name']),
                    subtitle: Text('Qty: ${item['quantity'] ?? 1}'),
                    trailing: Text(
                      '₹${item['price'] * (item['quantity'] ?? 1)}',
                    ),
                  );
                },
              ),
            ),
            Divider(),
            ListTile(
              title: Text('Subtotal'),
              trailing: Text('₹${subtotal.toStringAsFixed(0)}'),
            ),
            ListTile(
              title: Text('Discount Applied'),
              trailing: Text('-₹${discount.toStringAsFixed(0)} with wallet'),
            ),
            ListTile(
              title: Text(
                'Total Payable',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              trailing: Text(
                '₹${total.toStringAsFixed(0)}',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.green,
                ),
              ),
            ),
            SizedBox(height: 18),
            Row(
              children: [
                Checkbox(
                  value: payWithWallet,
                  onChanged: (val) {
                    setState(() {
                      payWithWallet = val!;
                    });
                  },
                ),
                Text('Pay with Wallet Balance'),
                Spacer(),
                Text(
                  'Wallet: ₹${widget.walletBalance.toStringAsFixed(0)}',
                  style: TextStyle(color: Colors.blue),
                ),
              ],
            ),
            SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0xFF1976D2),
                  padding: EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: () {
                  // Place order logic (stub)
                  showDialog(
                    context: context,
                    builder: (context) => AlertDialog(
                      title: Text('Order Placed!'),
                      content: Text('Your order has been placed successfully.'),
                      actions: [
                        TextButton(
                          onPressed: () => Navigator.pop(context),
                          child: Text('OK'),
                        ),
                      ],
                    ),
                  );
                },
                child: Text('Place Order', style: TextStyle(fontSize: 18)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
