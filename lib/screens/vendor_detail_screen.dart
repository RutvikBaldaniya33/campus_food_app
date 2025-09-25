import 'package:flutter/material.dart';

class VendorDetailScreen extends StatelessWidget {
  final Map<String, dynamic> vendor;
  VendorDetailScreen({Key? key, required this.vendor}) : super(key: key);

  final List<Map<String, dynamic>> reviews = [
    {
      'name': 'Amit Sharma',
      'rating': 5,
      'comment': 'Great food and quick service!',
    },
    {
      'name': 'Priya Singh',
      'rating': 4,
      'comment': 'Loved the dosa, but coffee was average.',
    },
    {'name': 'Rahul Verma', 'rating': 5, 'comment': 'Best canteen on campus!'},
  ];

  final List<Map<String, dynamic>> offers = [
    {
      'title': '15% Off on All Orders',
      'desc': 'Valid till 30th Sep. Use code BALLU15.',
    },
    {
      'title': 'Free Cold Coffee with Dosa',
      'desc': 'Only on Mondays, 12-2 PM.',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 220,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              title: Text(vendor['name'], style: TextStyle(fontSize: 20)),
              background: Image.asset(
                vendor['image'],
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => Container(
                  color: Colors.grey[300],
                  child: Center(
                    child: Icon(Icons.image, size: 80, color: Colors.grey),
                  ),
                ),
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.star, color: Colors.amber, size: 22),
                      SizedBox(width: 6),
                      Text(
                        vendor['rating'].toString(),
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                      SizedBox(width: 18),
                      Icon(
                        Icons.location_on,
                        color: Colors.redAccent,
                        size: 20,
                      ),
                      SizedBox(width: 6),
                      Text(vendor['location'], style: TextStyle(fontSize: 15)),
                    ],
                  ),
                  SizedBox(height: 10),
                  Row(
                    children: [
                      Icon(Icons.access_time, color: Colors.blueGrey, size: 20),
                      SizedBox(width: 6),
                      Text(
                        'Open: 9:00 AM - 8:00 PM',
                        style: TextStyle(fontSize: 15),
                      ),
                    ],
                  ),
                  SizedBox(height: 18),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Color(0xFF1976D2),
                        padding: EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      onPressed: () {
                        // Navigate to menu
                        Navigator.pushNamed(
                          context,
                          '/menu',
                          arguments: vendor,
                        );
                      },
                      child: Text('View Menu', style: TextStyle(fontSize: 16)),
                    ),
                  ),
                  SizedBox(height: 28),
                  Text(
                    'Customer Reviews',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 10),
                  SizedBox(
                    height: 120,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemCount: reviews.length,
                      separatorBuilder: (_, __) => SizedBox(width: 14),
                      itemBuilder: (context, i) {
                        final r = reviews[i];
                        return Container(
                          width: 220,
                          padding: EdgeInsets.all(14),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(16),
                            boxShadow: [
                              BoxShadow(color: Colors.black12, blurRadius: 4),
                            ],
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Icon(Icons.person, color: Colors.blueAccent),
                                  SizedBox(width: 8),
                                  Text(
                                    r['name'],
                                    style: TextStyle(
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ],
                              ),
                              SizedBox(height: 6),
                              Row(
                                children: List.generate(
                                  5,
                                  (j) => Icon(
                                    Icons.star,
                                    color: j < r['rating']
                                        ? Colors.amber
                                        : Colors.grey[300],
                                    size: 18,
                                  ),
                                ),
                              ),
                              SizedBox(height: 6),
                              Text(
                                r['comment'],
                                style: TextStyle(fontSize: 13),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  ),
                  SizedBox(height: 28),
                  Text(
                    'Offers & Discounts',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 10),
                  SizedBox(
                    height: 90,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemCount: offers.length,
                      separatorBuilder: (_, __) => SizedBox(width: 14),
                      itemBuilder: (context, i) {
                        final o = offers[i];
                        return Container(
                          width: 200,
                          padding: EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: Color(0xFF1976D2).withOpacity(0.08),
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                o['title'],
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 15,
                                ),
                              ),
                              SizedBox(height: 6),
                              Text(o['desc'], style: TextStyle(fontSize: 13)),
                            ],
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
