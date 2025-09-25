import 'package:flutter/material.dart';

class MenuManagementScreen extends StatefulWidget {
  @override
  State<MenuManagementScreen> createState() => _MenuManagementScreenState();
}

class _MenuManagementScreenState extends State<MenuManagementScreen> {
  List<Map<String, dynamic>> menuItems = [
    {
      'name': 'Masala Dosa',
      'desc': 'Crispy rice crepe with spicy potato filling.',
      'price': 40.0,
      'category': 'South Indian',
      'image': 'assets/images/masala_dosa.jpg',
      'available': true,
      'vegetarian': true,
      'spicy': true,
    },
    {
      'name': 'Paneer Roll',
      'desc': 'Soft roll stuffed with paneer and veggies.',
      'price': 50.0,
      'category': 'Snacks',
      'image': 'assets/images/paneer_roll.jpg',
      'available': false,
      'vegetarian': true,
      'spicy': false,
    },
  ];

  void _openEditForm(int? index) {
    final isNew = index == null;
    final item = isNew
        ? {
            'name': '',
            'desc': '',
            'price': 0.0,
            'category': '',
            'image': '',
            'available': true,
            'vegetarian': false,
            'spicy': false,
          }
        : Map<String, dynamic>.from(menuItems[index]);
    showDialog(
      context: context,
      builder: (context) {
        final nameController = TextEditingController(text: item['name']);
        final descController = TextEditingController(text: item['desc']);
        final priceController = TextEditingController(
          text: item['price'].toString(),
        );
        final categoryController = TextEditingController(
          text: item['category'],
        );
        String imagePath = item['image'];
        bool available = item['available'];
        bool vegetarian = item['vegetarian'];
        bool spicy = item['spicy'];
        return AlertDialog(
          title: Text(isNew ? 'Add New Item' : 'Edit Item'),
          content: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TextField(
                  controller: nameController,
                  decoration: InputDecoration(labelText: 'Item Name'),
                ),
                TextField(
                  controller: descController,
                  decoration: InputDecoration(labelText: 'Description'),
                ),
                TextField(
                  controller: priceController,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(labelText: 'Price'),
                ),
                TextField(
                  controller: categoryController,
                  decoration: InputDecoration(labelText: 'Category'),
                ),
                SizedBox(height: 12),
                Row(
                  children: [
                    imagePath.isNotEmpty
                        ? Image.asset(
                            imagePath,
                            width: 48,
                            height: 48,
                            fit: BoxFit.cover,
                          )
                        : Container(
                            width: 48,
                            height: 48,
                            color: Colors.grey[300],
                          ),
                    SizedBox(width: 12),
                    ElevatedButton(
                      onPressed: () {
                        // Upload image logic (stub)
                      },
                      child: Text('Upload Image'),
                    ),
                  ],
                ),
                SizedBox(height: 12),
                Row(
                  children: [
                    Checkbox(
                      value: vegetarian,
                      onChanged: (val) {
                        setState(() {
                          vegetarian = val!;
                        });
                      },
                    ),
                    Text('Vegetarian'),
                    SizedBox(width: 18),
                    Checkbox(
                      value: spicy,
                      onChanged: (val) {
                        setState(() {
                          spicy = val!;
                        });
                      },
                    ),
                    Text('Spicy'),
                  ],
                ),
                SwitchListTile(
                  title: Text('Available'),
                  value: available,
                  onChanged: (val) {
                    setState(() {
                      available = val;
                    });
                  },
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                final newItem = {
                  'name': nameController.text,
                  'desc': descController.text,
                  'price': double.tryParse(priceController.text) ?? 0.0,
                  'category': categoryController.text,
                  'image': imagePath,
                  'available': available,
                  'vegetarian': vegetarian,
                  'spicy': spicy,
                };
                setState(() {
                  if (isNew) {
                    menuItems.add(newItem);
                  } else {
                    menuItems[index] = newItem;
                  }
                });
                Navigator.pop(context);
              },
              child: Text(isNew ? 'Add Item' : 'Save Changes'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Menu Management')),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          children: [
            Expanded(
              child: ListView.separated(
                itemCount: menuItems.length,
                separatorBuilder: (_, __) => SizedBox(height: 16),
                itemBuilder: (context, index) {
                  final item = menuItems[index];
                  return Card(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                    elevation: 2,
                    child: ListTile(
                      leading: ClipRRect(
                        borderRadius: BorderRadius.circular(10),
                        child: Image.asset(
                          item['image'],
                          width: 48,
                          height: 48,
                          fit: BoxFit.cover,
                        ),
                      ),
                      title: Text(
                        item['name'],
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      subtitle: Text('₹${item['price']}'),
                      trailing: Switch(
                        value: item['available'],
                        onChanged: (val) {
                          setState(() {
                            menuItems[index]['available'] = val;
                          });
                        },
                      ),
                      onTap: () {
                        _openEditForm(index);
                      },
                    ),
                  );
                },
              ),
            ),
            SizedBox(height: 18),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0xFF1976D2),
                  padding: EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                icon: Icon(Icons.add),
                label: Text('Add New Item', style: TextStyle(fontSize: 16)),
                onPressed: () {
                  _openEditForm(null);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
