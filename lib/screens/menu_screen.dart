import 'package:flutter/material.dart';

class MenuScreen extends StatelessWidget {
  final Map<String, dynamic>? vendor;
  const MenuScreen({Key? key, this.vendor}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final vendorData =
        vendor ??
        ModalRoute.of(context)!.settings.arguments as Map<String, dynamic>?;
    if (vendorData == null) {
      return Scaffold(
        appBar: AppBar(title: Text('Menu')),
        body: Center(child: Text('No vendor selected.')),
      );
    }
    final menuItems = vendorData['menu'] as List<dynamic>? ?? [];
    return Scaffold(
      appBar: AppBar(
        title: Text('${vendorData['name']} Menu'),
        backgroundColor: Color(0xFF1565C0),
      ),
      body: Padding(
        padding: const EdgeInsets.all(18.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.asset(
                    vendorData['image'],
                    width: 70,
                    height: 70,
                    fit: BoxFit.cover,
                  ),
                ),
                SizedBox(width: 18),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      vendorData['name'],
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF1565C0),
                      ),
                    ),
                    SizedBox(height: 6),
                    Text(
                      vendorData['location'],
                      style: TextStyle(color: Colors.black54),
                    ),
                  ],
                ),
              ],
            ),
            SizedBox(height: 24),
            Text(
              'Menu',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1565C0),
              ),
            ),
            SizedBox(height: 12),
            Expanded(
              child: menuItems.isEmpty
                  ? Center(child: Text('No food items available.'))
                  : ListView.separated(
                      itemCount: menuItems.length,
                      separatorBuilder: (_, __) => SizedBox(height: 16),
                      itemBuilder: (context, index) {
                        final item = menuItems[index];
                        return Card(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                          elevation: 2,
                          child: ListTile(
                            leading: item['image'] != null
                                ? ClipRRect(
                                    borderRadius: BorderRadius.circular(8),
                                    child: Image.asset(
                                      item['image'],
                                      width: 48,
                                      height: 48,
                                      fit: BoxFit.cover,
                                    ),
                                  )
                                : null,
                            title: Text(
                              item['name'],
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                            subtitle: Text('₹${item['price']}'),
                            trailing: Icon(
                              Icons.add_shopping_cart,
                              color: Color(0xFF1565C0),
                            ),
                            onTap: () {
                              // Add to cart functionality can be added here
                            },
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
