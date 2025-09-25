import 'package:flutter/material.dart';
import 'profile_screen.dart';

class OrderTrackingScreen extends StatelessWidget {
  final int
  currentStatus; // 0:Placed, 1:Accepted, 2:Preparing, 3:Ready, 4:Picked Up
  OrderTrackingScreen({Key? key, required this.currentStatus})
    : super(key: key);

  final List<String> statuses = [
    'Placed',
    'Accepted',
    'Preparing',
    'Ready',
    'Picked Up',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Order Tracking')),
      body: Padding(
        padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 24),
        child: Column(
          children: [
            Text(
              'Order Status',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 30),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: List.generate(statuses.length, (i) {
                final isActive = i <= currentStatus;
                return Column(
                  children: [
                    Container(
                      width: 32,
                      height: 32,
                      decoration: BoxDecoration(
                        color: isActive ? Color(0xFF1976D2) : Colors.grey[300],
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: isActive ? Color(0xFF1976D2) : Colors.grey,
                          width: 2,
                        ),
                      ),
                      child: Icon(
                        Icons.check,
                        color: isActive ? Colors.white : Colors.grey,
                        size: 20,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      statuses[i],
                      style: TextStyle(
                        color: isActive ? Color(0xFF1976D2) : Colors.grey,
                        fontWeight: isActive
                            ? FontWeight.bold
                            : FontWeight.normal,
                      ),
                    ),
                  ],
                );
              }),
            ),
            // Connecting lines
            Container(
              margin: EdgeInsets.symmetric(vertical: 16),
              height: 2,
              width: double.infinity,
              child: Row(
                children: List.generate(statuses.length - 1, (i) {
                  final isActive = i < currentStatus;
                  return Expanded(
                    child: Container(
                      height: 2,
                      color: isActive ? Color(0xFF1976D2) : Colors.grey[300],
                    ),
                  );
                }),
              ),
            ),
            const SizedBox(height: 40),
            Text(
              'Current Status: ${statuses[currentStatus]}',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
            ),
            const SizedBox(height: 32),
            ElevatedButton.icon(
              icon: Icon(Icons.person),
              label: Text('Go to Profile'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Color(0xFF1976D2),
                padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => ProfileScreen()),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

