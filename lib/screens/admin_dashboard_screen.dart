import 'package:flutter/material.dart';

class AdminDashboardScreen extends StatelessWidget {
  final int totalVendors = 24;
  final int activeOrders = 18;
  final double totalWalletBalance = 32000.0;
  final int pendingApprovals = 3;

  final List<Map<String, dynamic>> sidebarItems = [
    {'icon': Icons.people, 'label': 'Vendor Management'},
    {'icon': Icons.restaurant_menu, 'label': 'Menu Oversight'},
    {'icon': Icons.receipt_long, 'label': 'Transaction Reports'},
    {'icon': Icons.report_problem, 'label': 'Complaint Management'},
    {'icon': Icons.analytics, 'label': 'Analytics'},
    {'icon': Icons.settings, 'label': 'Settings'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF5F8FA),
      body: Row(
        children: [
          // Sidebar
          Container(
            width: 240,
            color: Color(0xFF1976D2),
            child: Column(
              children: [
                SizedBox(height: 32),
                Text(
                  'Admin Panel',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 32),
                ...sidebarItems.map(
                  (item) => ListTile(
                    leading: Icon(item['icon'], color: Colors.white),
                    title: Text(
                      item['label'],
                      style: TextStyle(color: Colors.white),
                    ),
                    onTap: () {
                      // Navigation logic
                    },
                  ),
                ),
              ],
            ),
          ),
          // Main dashboard
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(40.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Dashboard Overview',
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF1976D2),
                    ),
                  ),
                  SizedBox(height: 40),
                  Row(
                    children: [
                      _dashboardCard(
                        'Total Vendors',
                        totalVendors.toString(),
                        Icons.people,
                        Colors.blue,
                      ),
                      SizedBox(width: 32),
                      _dashboardCard(
                        'Active Orders',
                        activeOrders.toString(),
                        Icons.shopping_bag,
                        Colors.orange,
                      ),
                      SizedBox(width: 32),
                      _dashboardCard(
                        'Total Wallet Balance',
                        '₹${totalWalletBalance.toStringAsFixed(0)}',
                        Icons.account_balance_wallet,
                        Colors.green,
                      ),
                      SizedBox(width: 32),
                      _dashboardCard(
                        'Pending Approvals',
                        pendingApprovals.toString(),
                        Icons.pending_actions,
                        Colors.red,
                      ),
                    ],
                  ),
                  // ...additional dashboard widgets...
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _dashboardCard(
    String title,
    String value,
    IconData icon,
    Color color,
  ) {
    return Expanded(
      child: Card(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
        elevation: 3,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 32, horizontal: 22),
          child: Column(
            children: [
              Icon(icon, color: color, size: 36),
              SizedBox(height: 16),
              Text(
                value,
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  color: color,
                ),
              ),
              SizedBox(height: 10),
              Text(
                title,
                style: TextStyle(color: Colors.grey[700], fontSize: 16),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
