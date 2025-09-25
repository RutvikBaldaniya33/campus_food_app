import 'package:flutter/material.dart';
import 'profile_screen.dart';
import 'order_tracking_screen.dart';

class HomeScreen extends StatefulWidget {
  HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;
  int _selectedCategoryIndex = -1; // -1 means all categories
  final TextEditingController _searchController = TextEditingController();

  final List<Map<String, dynamic>> categories = [
    {'label': 'Canteens', 'icon': Icons.restaurant, 'type': 'canteen'},
    {'label': 'Snack Stalls', 'icon': Icons.fastfood, 'type': 'snack'},
    {'label': 'Cafes', 'icon': Icons.local_cafe, 'type': 'cafe'},
  ];

  final List<Map<String, dynamic>> vendors = [
    {
      'name': 'Ballu Bhai Canteen',
      'location': 'Main Hall',
      'isOpen': true,
      'rating': 4.5,
      'image': 'assets/images/vendor1.jpg',
      'type': 'canteen',
      'menu': [
        {'name': 'Dosa', 'price': 40, 'image': 'assets/images/dosa.jpg'},
        {
          'name': 'Cold Coffee',
          'price': 30,
          'image': 'assets/images/cold_coffee.jpg',
        },
        {'name': 'Idli Sambar', 'price': 35, 'image': 'assets/images/idli.jpg'},
        {
          'name': 'Paneer Roll',
          'price': 50,
          'image': 'assets/images/paneer_roll.jpg',
        },
        {
          'name': 'Veg Thali',
          'price': 80,
          'image': 'assets/images/veg_thali.jpg',
        },
        {
          'name': 'Chole Bhature',
          'price': 60,
          'image': 'assets/images/chole_bhature.jpg',
        },
        {'name': 'Poha', 'price': 25, 'image': 'assets/images/poha.jpg'},
      ],
    },
    {
      'name': 'Snack Express',
      'location': 'Food Court',
      'isOpen': false,
      'rating': 4.2,
      'image': 'assets/images/vendor2.jpg',
      'type': 'snack',
      'menu': [
        {
          'name': 'Sandwich',
          'price': 35,
          'image': 'assets/images/sandwich.jpg',
        },
        {'name': 'Pizza', 'price': 80, 'image': 'assets/images/pizza.jpg'},
        {'name': 'Burger', 'price': 45, 'image': 'assets/images/burger.jpg'},
        {
          'name': 'French Fries',
          'price': 30,
          'image': 'assets/images/fries.jpg',
        },
        {
          'name': 'Spring Roll',
          'price': 40,
          'image': 'assets/images/spring_roll.jpg',
        },
        {'name': 'Samosa', 'price': 20, 'image': 'assets/images/samosa.jpg'},
        {'name': 'Pasta', 'price': 55, 'image': 'assets/images/pasta.jpg'},
      ],
    },
    {
      'name': 'Campus Cafe',
      'location': 'Library',
      'isOpen': true,
      'rating': 4.8,
      'image': 'assets/images/vendor3.jpg',
      'type': 'cafe',
      'menu': [
        {
          'name': 'Coffee',
          'price': 25,
          'image': 'assets/images/cafe_coffee.jpg',
        },
        {'name': 'Brownie', 'price': 50, 'image': 'assets/images/brownie.jpg'},
        {'name': 'Muffin', 'price': 35, 'image': 'assets/images/muffin.jpg'},
        {
          'name': 'Chocolate Shake',
          'price': 45,
          'image': 'assets/images/choco_shake.jpg',
        },
        {
          'name': 'Garlic Bread',
          'price': 30,
          'image': 'assets/images/garlic_bread.jpg',
        },
        {'name': 'Tea', 'price': 15, 'image': 'assets/images/tea.jpg'},
        {
          'name': 'Croissant',
          'price': 40,
          'image': 'assets/images/croissant.jpg',
        },
      ],
    },
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  void _openVendorMenu(Map<String, dynamic> vendor) {
    Navigator.pushNamed(context, '/menu', arguments: vendor);
  }

  Widget _buildContent() {
    if (_selectedIndex == 2) {
      return OrderTrackingScreen(currentStatus: 2);
    } else if (_selectedIndex == 3) {
      return ProfileScreen();
    } else if (_selectedIndex == 1) {
      // Offers tab content
      final List<Map<String, dynamic>> offers = [
        {
          'title': '15% Off on All Orders',
          'desc': 'Valid till 30th Sep. Use code BALLU15.',
        },
        {
          'title': 'Free Cold Coffee with Dosa',
          'desc': 'Only on Mondays, 12-2 PM.',
        },
        {
          'title': 'Combo Meal @ ₹99',
          'desc': 'Get any roll + cold drink for just ₹99.',
        },
      ];
      return Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Offers & Discounts',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1565C0),
              ),
            ),
            SizedBox(height: 24),
            Expanded(
              child: ListView.separated(
                itemCount: offers.length,
                separatorBuilder: (_, __) => SizedBox(height: 18),
                itemBuilder: (context, i) {
                  final o = offers[i];
                  return Card(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    elevation: 2,
                    child: Padding(
                      padding: const EdgeInsets.all(18.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            o['title'],
                            style: TextStyle(
                              fontSize: 17,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF1565C0),
                            ),
                          ),
                          SizedBox(height: 8),
                          Text(o['desc'], style: TextStyle(fontSize: 15)),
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
    // Default: home content
    final filteredVendors = vendors.where((vendor) {
      final matchesSearch =
          _searchController.text.isEmpty ||
          vendor['name'].toLowerCase().contains(
            _searchController.text.toLowerCase(),
          ) ||
          vendor['location'].toLowerCase().contains(
            _searchController.text.toLowerCase(),
          );
      final matchesCategory =
          _selectedCategoryIndex == -1 ||
          vendor['type'] == categories[_selectedCategoryIndex]['type'];
      return matchesSearch && matchesCategory;
    }).toList();
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
            child: TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: 'Search for food or vendors',
                prefixIcon: Icon(Icons.search, color: Color(0xFF1565C0)),
                filled: true,
                fillColor: Colors.white,
                contentPadding: EdgeInsets.symmetric(vertical: 16),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(24),
                  borderSide: BorderSide.none,
                ),
              ),
              onChanged: (_) {
                setState(() {});
              },
            ),
          ),
          SizedBox(
            height: 70,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 20),
              itemCount: categories.length,
              separatorBuilder: (_, __) => SizedBox(width: 16),
              itemBuilder: (context, index) {
                final cat = categories[index];
                final isSelected = _selectedCategoryIndex == index;
                return GestureDetector(
                  onTap: () {
                    setState(() {
                      _selectedCategoryIndex = isSelected ? -1 : index;
                    });
                    // Remove auto-open vendor menu on category tap
                  },
                  child: Card(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(18),
                    ),
                    color: isSelected ? Color(0xFF1565C0) : Colors.white,
                    elevation: 2,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 18,
                        vertical: 10,
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            cat['icon'],
                            color: isSelected
                                ? Colors.white
                                : Color(0xFF1565C0),
                            size: 28,
                          ),
                          SizedBox(height: 6),
                          Text(
                            cat['label'],
                            style: TextStyle(
                              fontWeight: FontWeight.w500,
                              color: isSelected
                                  ? Colors.white
                                  : Color(0xFF1565C0),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 18),
          ListView.separated(
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            padding: const EdgeInsets.symmetric(horizontal: 20),
            itemCount: filteredVendors.length,
            separatorBuilder: (_, __) => SizedBox(height: 16),
            itemBuilder: (context, index) {
              final vendor = filteredVendors[index];
              return GestureDetector(
                onTap: () {
                  _openVendorMenu(vendor);
                },
                child: Card(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                  elevation: 3,
                  child: Padding(
                    padding: const EdgeInsets.all(14.0),
                    child: Row(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(14),
                          child: Image.asset(
                            vendor['image'],
                            width: 56,
                            height: 56,
                            fit: BoxFit.cover,
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                vendor['name'],
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFF1565C0),
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                vendor['location'],
                                style: TextStyle(color: Colors.black54),
                              ),
                              const SizedBox(height: 6),
                              Row(
                                children: [
                                  Icon(
                                    Icons.star,
                                    color: Colors.amber,
                                    size: 18,
                                  ),
                                  Text(
                                    vendor['rating'].toString(),
                                    style: TextStyle(
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                  const SizedBox(width: 12),
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 10,
                                      vertical: 4,
                                    ),
                                    decoration: BoxDecoration(
                                      color: vendor['isOpen']
                                          ? Colors.green[100]
                                          : Colors.red[100],
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: Text(
                                      vendor['isOpen'] ? 'Open' : 'Closed',
                                      style: TextStyle(
                                        color: vendor['isOpen']
                                            ? Colors.green
                                            : Colors.red,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Professional white and blue gradient background
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.white, Color(0xFF1565C0)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(child: _buildContent()),
      ),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Color(0xFF1565C0),
        unselectedItemColor: Colors.grey,
        showUnselectedLabels: true,
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(
            icon: Icon(Icons.local_offer),
            label: 'Offers',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.receipt_long),
            label: 'Orders',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}
