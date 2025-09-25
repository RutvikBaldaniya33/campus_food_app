import 'package:flutter/material.dart';

class NotificationScreen extends StatelessWidget {
  final List<Map<String, dynamic>> notifications = [
    {
      'message': 'Your order #1234 is Ready for Pickup!',
      'timestamp': DateTime(2025, 9, 24, 10, 30),
    },
    {
      'message': 'Ballu Bhai Canteen has a new 15% discount!',
      'timestamp': DateTime(2025, 9, 23, 16, 45),
    },
    {
      'message': 'Your wallet balance is low. Recharge now!',
      'timestamp': DateTime(2025, 9, 22, 9, 10),
    },
    {
      'message': 'System maintenance scheduled on 15th Aug.',
      'timestamp': DateTime(2025, 9, 20, 18, 0),
    },
  ];

  String _formatTimestamp(DateTime dt) {
    // Format: '24 Sep, 10:30 AM'
    String day = dt.day.toString().padLeft(2, '0');
    String month = _monthName(dt.month);
    String hour = dt.hour > 12 ? (dt.hour - 12).toString() : dt.hour.toString();
    String minute = dt.minute.toString().padLeft(2, '0');
    String ampm = dt.hour >= 12 ? 'PM' : 'AM';
    return '$day $month, $hour:$minute $ampm';
  }

  String _monthName(int month) {
    const months = [
      '',
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec',
    ];
    return months[month];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Notifications')),
      body: ListView.separated(
        padding: EdgeInsets.all(18),
        itemCount: notifications.length,
        separatorBuilder: (_, __) => Divider(height: 1),
        itemBuilder: (context, index) {
          final notif = notifications[index];
          return ListTile(
            leading: Icon(Icons.notifications, color: Colors.blueAccent),
            title: Text(
              notif['message'],
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
            ),
            subtitle: Text(
              _formatTimestamp(notif['timestamp']),
              style: TextStyle(color: Colors.grey[600], fontSize: 13),
            ),
            trailing: Icon(Icons.chevron_right, color: Colors.grey[400]),
          );
        },
      ),
    );
  }
}
