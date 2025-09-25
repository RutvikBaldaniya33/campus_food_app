import 'package:flutter/material.dart';

class OrderConfirmationScreen extends StatefulWidget {
  final List<Map<String, dynamic>> orderItems;
  final double total;
  OrderConfirmationScreen({
    Key? key,
    required this.orderItems,
    required this.total,
  }) : super(key: key);

  @override
  State<OrderConfirmationScreen> createState() =>
      _OrderConfirmationScreenState();
}

class _OrderConfirmationScreenState extends State<OrderConfirmationScreen> {
  final List<String> timeSlots = [
    '12:00 PM - 12:15 PM',
    '12:15 PM - 12:30 PM',
    '12:30 PM - 12:45 PM',
    '12:45 PM - 1:00 PM',
  ];
  int selectedSlot = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Order Confirmation')),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Order Summary',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            ...widget.orderItems.map(
              (item) => ListTile(
                title: Text(item['name']),
                trailing: Text(
                  '₹${(item['price'] - item['discount']).toStringAsFixed(0)}',
                ),
              ),
            ),
            Divider(),
            ListTile(
              title: Text(
                'Total',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              trailing: Text(
                '₹${widget.total.toStringAsFixed(0)}',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(height: 24),
            Text(
              'Choose Pickup Time',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
            ),
            const SizedBox(height: 10),
            Wrap(
              spacing: 12,
              children: List.generate(
                timeSlots.length,
                (i) => ChoiceChip(
                  label: Text(timeSlots[i]),
                  selected: selectedSlot == i,
                  onSelected: (selected) {
                    setState(() {
                      selectedSlot = i;
                    });
                  },
                  selectedColor: Colors.orangeAccent,
                ),
              ),
            ),
            Spacer(),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0xFF1976D2),
                  padding: EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                onPressed: () {
                  // Confirm order logic
                  Navigator.pushNamed(context, '/order_tracking');
                },
                child: Text('Confirm Order', style: TextStyle(fontSize: 18)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
