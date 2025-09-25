import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';

class SalesReportsScreen extends StatelessWidget {
  final double totalRevenue = 12500.0;
  final double avgOrderValue = 210.0;
  final int numOrders = 60;
  final List<Map<String, dynamic>> topItems = [
    {'name': 'Masala Dosa', 'sales': 32},
    {'name': 'Paneer Roll', 'sales': 21},
    {'name': 'Cold Coffee', 'sales': 18},
  ];
  final List<Map<String, dynamic>> lowStock = [
    {'name': 'Paneer Roll', 'stock': 5},
    {'name': 'Cold Coffee', 'stock': 3},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Sales Reports')),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: ListView(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _metricCard(
                  'Total Revenue',
                  '₹${totalRevenue.toStringAsFixed(0)}',
                  Colors.green,
                ),
                _metricCard(
                  'Avg Order Value',
                  '₹${avgOrderValue.toStringAsFixed(0)}',
                  Colors.blue,
                ),
                _metricCard('Orders', numOrders.toString(), Colors.orange),
              ],
            ),
            SizedBox(height: 32),
            Text(
              'Sales Trends',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 12),
            SizedBox(
              height: 220,
              child: LineChart(
                LineChartData(
                  lineBarsData: [
                    LineChartBarData(
                      spots: [
                        FlSpot(1, 200),
                        FlSpot(2, 300),
                        FlSpot(3, 250),
                        FlSpot(4, 400),
                        FlSpot(5, 350),
                        FlSpot(6, 500),
                        FlSpot(7, 450),
                      ],
                      isCurved: true,
                      color: Colors.red,
                      barWidth: 4,
                      dotData: FlDotData(show: false),
                    ),
                  ],
                  titlesData: FlTitlesData(
                    leftTitles: AxisTitles(
                      sideTitles: SideTitles(showTitles: true),
                    ),
                    bottomTitles: AxisTitles(
                      sideTitles: SideTitles(showTitles: true),
                    ),
                  ),
                  borderData: FlBorderData(show: false),
                ),
              ),
            ),
            SizedBox(height: 32),
            Text(
              'Top-Selling Items',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            ...topItems.map(
              (item) => ListTile(
                leading: Icon(Icons.star, color: Colors.amber),
                title: Text(item['name']),
                trailing: Text('Sold: ${item['sales']}'),
              ),
            ),
            SizedBox(height: 32),
            Text(
              'Inventory Insights',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            ...lowStock.map(
              (item) => ListTile(
                leading: Icon(Icons.warning, color: Colors.red),
                title: Text(item['name']),
                subtitle: Text('Stock: ${item['stock']}'),
                trailing: ElevatedButton(
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),
                  onPressed: () {
                    // Update stock logic (stub)
                  },
                  child: Text('Update Stock'),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _metricCard(String title, String value, Color color) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 18),
        child: Column(
          children: [
            Text(
              value,
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
            SizedBox(height: 8),
            Text(
              title,
              style: TextStyle(color: Colors.grey[700], fontSize: 15),
            ),
          ],
        ),
      ),
    );
  }
}
