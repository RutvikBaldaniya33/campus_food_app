import 'package:flutter/material.dart';

class KitchenDisplayScreen extends StatefulWidget {
  @override
  State<KitchenDisplayScreen> createState() => _KitchenDisplayScreenState();
}

class _KitchenDisplayScreenState extends State<KitchenDisplayScreen> {
  List<Map<String, dynamic>> newOrders = [
    {
      'id': 'ORD123',
      'items': ['Masala Dosa', 'Cold Coffee'],
      'student': 'Amit Sharma',
      'pickup': '12:15 PM',
    },
    {
      'id': 'ORD124',
      'items': ['Paneer Roll'],
      'student': 'Priya Singh',
      'pickup': '12:30 PM',
    },
  ];
  List<Map<String, dynamic>> preparingOrders = [
    {
      'id': 'ORD120',
      'items': ['Veg Cutlet'],
      'student': 'Rahul Verma',
      'pickup': '12:00 PM',
    },
  ];
  List<Map<String, dynamic>> readyOrders = [
    {
      'id': 'ORD119',
      'items': ['Masala Dosa'],
      'student': 'Sneha Patel',
      'pickup': '11:45 AM',
    },
  ];

  void _acceptOrder(int index) {
    setState(() {
      preparingOrders.add(newOrders[index]);
      newOrders.removeAt(index);
    });
  }

  void _rejectOrder(int index) {
    setState(() {
      newOrders.removeAt(index);
    });
  }

  void _markPreparing(int index) {
    setState(() {
      readyOrders.add(preparingOrders[index]);
      preparingOrders.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Kitchen Display System'),
        actions: [
          IconButton(
            icon: Icon(Icons.notifications_active, color: Colors.amber),
            onPressed: () {
              // Play notification sound logic (stub)
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(18.0),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _orderColumn(
              'New Orders',
              newOrders,
              (i) => _acceptOrder(i),
              (i) => _rejectOrder(i),
              acceptLabel: 'Accept',
              rejectLabel: 'Reject',
            ),
            SizedBox(width: 18),
            _orderColumn(
              'Preparing',
              preparingOrders,
              (i) => _markPreparing(i),
              null,
              acceptLabel: 'Mark Ready',
            ),
            SizedBox(width: 18),
            _orderColumn('Ready for Pickup', readyOrders, null, null),
          ],
        ),
      ),
    );
  }

  Widget _orderColumn(
    String title,
    List<Map<String, dynamic>> orders,
    Function(int)? onAccept,
    Function(int)? onReject, {
    String acceptLabel = '',
    String rejectLabel = '',
  }) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 12),
          Expanded(
            child: ListView.separated(
              itemCount: orders.length,
              separatorBuilder: (_, __) => SizedBox(height: 12),
              itemBuilder: (context, index) {
                final order = orders[index];
                return Card(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  elevation: 2,
                  child: Padding(
                    padding: const EdgeInsets.all(14.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Order ID: ${order['id']}',
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        Text('Items: ' + order['items'].join(', ')),
                        Text('Student: ${order['student']}'),
                        Text('Pickup: ${order['pickup']}'),
                        SizedBox(height: 8),
                        Row(
                          children: [
                            if (onAccept != null)
                              ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Color(0xFF1976D2),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                ),
                                onPressed: () => onAccept(index),
                                child: Text(acceptLabel),
                              ),
                            if (onReject != null) SizedBox(width: 10),
                            if (onReject != null)
                              ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.red,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                ),
                                onPressed: () => onReject(index),
                                child: Text(rejectLabel),
                              ),
                          ],
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
