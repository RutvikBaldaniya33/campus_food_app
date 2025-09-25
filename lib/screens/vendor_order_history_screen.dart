import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';

class VendorOrderHistoryScreen extends StatefulWidget {
  const VendorOrderHistoryScreen({Key? key}) : super(key: key);

  @override
  State<VendorOrderHistoryScreen> createState() =>
      _VendorOrderHistoryScreenState();
}

class _VendorOrderHistoryScreenState extends State<VendorOrderHistoryScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';
  int? _sortColumnIndex;
  bool _sortAscending = true;

  List<Map<String, dynamic>> orders = [
    {
      'id': 'ORD001',
      'date': '2025-09-21',
      'student': 'Amit Sharma',
      'items': 'Dosa, Coffee',
      'amount': 120.0,
    },
    {
      'id': 'ORD002',
      'date': '2025-09-21',
      'student': 'Priya Singh',
      'items': 'Sandwich, Juice',
      'amount': 90.0,
    },
    {
      'id': 'ORD003',
      'date': '2025-09-20',
      'student': 'Rahul Verma',
      'items': 'Pizza',
      'amount': 150.0,
    },
    {
      'id': 'ORD004',
      'date': '2025-09-20',
      'student': 'Sneha Patel',
      'items': 'Burger, Fries',
      'amount': 130.0,
    },
    {
      'id': 'ORD005',
      'date': '2025-09-19',
      'student': 'Vikas Kumar',
      'items': 'Roll, Cold Drink',
      'amount': 99.0,
    },
  ];

  List<Map<String, dynamic>> get filteredOrders {
    if (_searchQuery.isEmpty) return orders;
    return orders
        .where(
          (order) =>
              order['id'].toLowerCase().contains(_searchQuery.toLowerCase()) ||
              order['student'].toLowerCase().contains(
                    _searchQuery.toLowerCase(),
                  ) ||
              order['items'].toLowerCase().contains(_searchQuery.toLowerCase()),
        )
        .toList();
  }

  void _onSort(int columnIndex, bool ascending) {
    setState(() {
      _sortColumnIndex = columnIndex;
      _sortAscending = ascending;
      orders.sort((a, b) {
        final aValue;
        final bValue;
        switch (columnIndex) {
          case 1:
            aValue = a['date'];
            bValue = b['date'];
            break;
          case 2:
            aValue = a['student'];
            bValue = b['student'];
            break;
          case 3:
            aValue = a['items'];
            bValue = b['items'];
            break;
          case 4:
            aValue = a['amount'];
            bValue = b['amount'];
            break;
          default:
            aValue = a['id'];
            bValue = b['id'];
            break;
        }
        final comparison = aValue.toString().compareTo(bValue.toString());
        return ascending ? comparison : -comparison;
      });
    });
  }

  void _deleteOrder(String orderId) {
    setState(() {
      orders.removeWhere((order) => order['id'] == orderId);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Order History'),
        backgroundColor: Color(0xFF1565C0),
      ),
      body: Padding(
        padding: const EdgeInsets.all(18.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: 'Search orders...',
                prefixIcon: Icon(Icons.search, color: Color(0xFF1565C0)),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(18),
                  borderSide: BorderSide.none,
                ),
              ),
              onChanged: (val) {
                setState(() {
                  _searchQuery = val;
                });
              },
            ),
            const SizedBox(height: 18),
            Expanded(
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: DataTable(
                  sortColumnIndex: _sortColumnIndex,
                  sortAscending: _sortAscending,
                  columns: [
                    DataColumn(label: Text('Order ID'), onSort: (i, asc) => _onSort(i, asc)),
                    DataColumn(
                      label: Text('Date'),
                      onSort: (i, asc) => _onSort(i, asc),
                    ),
                    DataColumn(
                      label: Text('Student Name'),
                      onSort: (i, asc) => _onSort(i, asc),
                    ),
                    DataColumn(
                      label: Text('Items'),
                      onSort: (i, asc) => _onSort(i, asc),
                    ),
                    DataColumn(
                      label: Text('Total Amount'),
                      numeric: true,
                      onSort: (i, asc) => _onSort(i, asc),
                    ),
                    DataColumn(label: Text('Actions')),
                  ],
                  rows: filteredOrders
                      .map(
                        (order) => DataRow(
                          cells: [
                            DataCell(Text(order['id'])),
                            DataCell(Text(order['date'])),
                            DataCell(Text(order['student'])),
                            DataCell(Text(order['items'])),
                            DataCell(Text('₹${order['amount']}')),
                            DataCell(
                              IconButton(
                                icon: Icon(Icons.delete, color: Colors.red),
                                onPressed: () {
                                  _deleteOrder(order['id']);
                                },
                              ),
                            ),
                          ],
                        ),
                      )
                      .toList(),
                ),
              ),
            ),
            const SizedBox(height: 24),
            Text(
              'Daily Sales',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1565C0),
              ),
            ),
            SizedBox(
              height: 160,
              child: BarChart(
                BarChartData(
                  alignment: BarChartAlignment.spaceAround,
                  barTouchData: BarTouchData(enabled: false),
                  titlesData: FlTitlesData(
                    leftTitles: AxisTitles(
                      sideTitles: SideTitles(showTitles: true),
                    ),
                    bottomTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        getTitlesWidget: (double value, TitleMeta meta) {
                          final days = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri'];
                          return Text(days[value.toInt()]);
                        },
                      ),
                    ),
                  ),
                  borderData: FlBorderData(show: false),
                  barGroups: [
                    BarChartGroupData(
                      x: 0,
                      barRods: [
                        BarChartRodData(toY: 5, color: Color(0xFF1565C0)),
                      ],
                    ),
                    BarChartGroupData(
                      x: 1,
                      barRods: [
                        BarChartRodData(toY: 7, color: Color(0xFF1565C0)),
                      ],
                    ),
                    BarChartGroupData(
                      x: 2,
                      barRods: [
                        BarChartRodData(toY: 4, color: Color(0xFF1565C0)),
                      ],
                    ),
                    BarChartGroupData(
                      x: 3,
                      barRods: [
                        BarChartRodData(toY: 8, color: Color(0xFF1565C0)),
                      ],
                    ),
                    BarChartGroupData(
                      x: 4,
                      barRods: [
                        BarChartRodData(toY: 6, color: Color(0xFF1565C0)),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}