import 'package:flutter/material.dart';

class VendorDashboardScreen extends StatefulWidget {
  const VendorDashboardScreen({Key? key}) : super(key: key);

  @override
  State<VendorDashboardScreen> createState() => _VendorDashboardScreenState();
}

class _VendorDashboardScreenState extends State<VendorDashboardScreen> {
  int _selectedIndex = 0;
  final List<String> _tabs = [
    'Menu Management',
    'Discount Configuration',
    'Order Management',
    'Sales Reports',
    'Profile',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Row(
        children: [
          Container(
            width: 220,
            color: Color(0xFF1565C0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(
                    vertical: 32.0,
                    horizontal: 18,
                  ),
                  child: Text(
                    'Vendor Panel',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
                ...List.generate(
                  _tabs.length,
                  (i) => ListTile(
                    leading: _getIconForTab(i),
                    title: Text(
                      _tabs[i],
                      style: TextStyle(color: Colors.white),
                    ),
                    selected: _selectedIndex == i,
                    selectedTileColor: Colors.blue[700],
                    onTap: () => setState(() => _selectedIndex = i),
                  ),
                ),
              ],
            ),
          ),
          Expanded(child: _buildTabContent(_selectedIndex)),
        ],
      ),
    );
  }

  Widget _buildTabContent(int index) {
    switch (index) {
      case 0:
        return _menuManagement();
      case 1:
        return _discountConfiguration();
      case 2:
        return _orderManagement();
      case 3:
        return _salesReports();
      case 4:
        return _profileManagement();
      default:
        return Center(child: Text('Select a tab'));
    }
  }

  // Store menu items in state for add/edit/delete
  List<Map<String, dynamic>> _menuItems = [
    {
      'name': 'Dosa',
      'price': 40,
      'image': 'assets/images/dosa.jpg',
      'desc': 'Crispy South Indian pancake.',
    },
    {
      'name': 'Cold Coffee',
      'price': 30,
      'image': 'assets/images/cold_coffee.jpg',
      'desc': 'Chilled coffee beverage.',
    },
    {
      'name': 'Paneer Roll',
      'price': 50,
      'image': 'assets/images/paneer_roll.jpg',
      'desc': 'Spicy paneer wrap.',
    },
  ];

  Widget _menuManagement() {
    return Padding(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Menu Management',
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 18),
          ElevatedButton.icon(
            icon: Icon(Icons.add),
            label: Text('Add New Item'),
            onPressed: () {
              _showAddEditMenuItemDialog();
            },
          ),
          SizedBox(height: 18),
          Expanded(
            child: ListView.separated(
              itemCount: _menuItems.length,
              separatorBuilder: (_, __) => SizedBox(height: 16),
              itemBuilder: (context, i) {
                final item = _menuItems[i];
                return Card(
                  child: ListTile(
                    leading: item['image'] != null
                        ? Image.asset(
                            item['image'],
                            width: 48,
                            height: 48,
                            fit: BoxFit.cover,
                          )
                        : null,
                    title: Text(item['name']),
                    subtitle: Text('${item['desc']}\n₹${item['price']}'),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: Icon(Icons.edit),
                          onPressed: () {
                            _showAddEditMenuItemDialog(editItem: item, editIndex: i);
                          },
                        ),
                        IconButton(
                          icon: Icon(Icons.delete),
                          onPressed: () {
                            setState(() {
                              _menuItems.removeAt(i);
                            });
                          },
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

  void _showAddEditMenuItemDialog({Map<String, dynamic>? editItem, int? editIndex}) {
    final nameController = TextEditingController(text: editItem?['name'] ?? '');
    final priceController = TextEditingController(text: editItem != null ? editItem['price'].toString() : '');
    final descController = TextEditingController(text: editItem?['desc'] ?? '');
    final imageController = TextEditingController(text: editItem?['image'] ?? '');
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text(editItem == null ? 'Add Menu Item' : 'Edit Menu Item'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: nameController,
                  decoration: InputDecoration(labelText: 'Name'),
                ),
                TextField(
                  controller: priceController,
                  decoration: InputDecoration(labelText: 'Price'),
                  keyboardType: TextInputType.number,
                ),
                TextField(
                  controller: descController,
                  decoration: InputDecoration(labelText: 'Description'),
                ),
                TextField(
                  controller: imageController,
                  decoration: InputDecoration(labelText: 'Image Path'),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              child: Text('Cancel'),
              onPressed: () => Navigator.of(context).pop(),
            ),
            ElevatedButton(
              child: Text(editItem == null ? 'Add' : 'Save'),
              onPressed: () {
                final name = nameController.text.trim();
                final price = int.tryParse(priceController.text.trim()) ?? 0;
                final desc = descController.text.trim();
                final image = imageController.text.trim();
                if (name.isNotEmpty && desc.isNotEmpty && price > 0) {
                  setState(() {
                    if (editItem == null) {
                      _menuItems.add({
                        'name': name,
                        'price': price,
                        'desc': desc,
                        'image': image,
                      });
                    } else if (editIndex != null) {
                      _menuItems[editIndex] = {
                        'name': name,
                        'price': price,
                        'desc': desc,
                        'image': image,
                      };
                    }
                  });
                  Navigator.of(context).pop();
                }
              },
            ),
          ],
        );
      },
    );
  }

  Widget _discountConfiguration() {
    return Padding(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Discount Configuration',
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 18),
          ElevatedButton.icon(
            icon: Icon(Icons.local_offer),
            label: Text('Add Discount'),
            onPressed: () {}, // Add discount logic
          ),
          SizedBox(height: 18),
          Card(
            child: ListTile(
              title: Text('15% Off on All Orders'),
              subtitle: Text('Valid till 30th Sep. Use code BALLU15.'),
              trailing: IconButton(icon: Icon(Icons.delete), onPressed: () {}),
            ),
          ),
        ],
      ),
    );
  }

  Widget _orderManagement() {
    final List<Map<String, dynamic>> orders = [
      {
        'id': 'ORD001',
        'date': '2025-09-21',
        'student': 'Amit Sharma',
        'items': 'Dosa, Coffee',
        'amount': 120.0,
        'status': 'Pending',
      },
      {
        'id': 'ORD002',
        'date': '2025-09-21',
        'student': 'Priya Singh',
        'items': 'Sandwich, Juice',
        'amount': 90.0,
        'status': 'Completed',
      },
    ];
    return Padding(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Order Management',
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 18),
          Expanded(
            child: ListView.separated(
              itemCount: orders.length,
              separatorBuilder: (_, __) => SizedBox(height: 16),
              itemBuilder: (context, i) {
                final order = orders[i];
                return Card(
                  child: ListTile(
                    title: Text('Order #${order['id']}'),
                    subtitle: Text(
                      '${order['student']}\n${order['items']}\n₹${order['amount']}',
                    ),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          order['status'],
                          style: TextStyle(
                            color: order['status'] == 'Pending'
                                ? Colors.orange
                                : Colors.green,
                          ),
                        ),
                        IconButton(icon: Icon(Icons.check), onPressed: () {}),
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

  Widget _salesReports() {
    return Padding(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Sales Reports',
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 18),
          Card(
            child: ListTile(
              title: Text('Total Sales'),
              subtitle: Text('₹5600'),
            ),
          ),
          Card(
            child: ListTile(
              title: Text('Top Selling Item'),
              subtitle: Text('Masala Dosa'),
            ),
          ),
        ],
      ),
    );
  }

  Widget _profileManagement() {
    return Padding(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Profile Management',
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 18),
          Card(
            child: ListTile(
              leading: Icon(Icons.store, size: 40, color: Color(0xFF1565C0)),
              title: Text('Ballu Bhai Canteen'),
              subtitle: Text('Contact: 9998887777\nLocation: Main Hall'),
              trailing: IconButton(icon: Icon(Icons.edit), onPressed: () {}),
            ),
          ),
        ],
      ),
    );
  }

  Icon _getIconForTab(int i) {
    switch (i) {
      case 0:
        return Icon(Icons.restaurant_menu, color: Colors.white);
      case 1:
        return Icon(Icons.local_offer, color: Colors.white);
      case 2:
        return Icon(Icons.receipt_long, color: Colors.white);
      case 3:
        return Icon(Icons.bar_chart, color: Colors.white);
      case 4:
        return Icon(Icons.person, color: Colors.white);
      default:
        return Icon(Icons.circle, color: Colors.white);
    }
  }
}