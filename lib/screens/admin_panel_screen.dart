import 'package:flutter/material.dart';

// --- Models for Type Safety ---
class AdminUser {
  final String campusId;
  final String name;
  final String email;
  final String joinDate;

  AdminUser({
    required this.campusId,
    required this.name,
    required this.email,
    required this.joinDate,
  });
}

class AdminVendor {
  final String name;
  final String status;
  final String contact;

  AdminVendor({
    required this.name,
    required this.status,
    required this.contact,
  });
}

// --- UI Constants ---
const _primaryColor = Color(0xFF1565C0);
const _contentPadding = EdgeInsets.all(18.0);
const _cardBorderRadius = 18.0;

class AdminPanelScreen extends StatefulWidget {
  const AdminPanelScreen({Key? key}) : super(key: key);

  @override
  State<AdminPanelScreen> createState() => _AdminPanelScreenState();
}

class _AdminPanelScreenState extends State<AdminPanelScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final ValueNotifier<String> _userSearchQuery = ValueNotifier('');
  final ValueNotifier<String> _vendorSearchQuery = ValueNotifier('');

  // Using strongly-typed models instead of Maps
  final List<AdminUser> users = [
    AdminUser(
      campusId: 'STU001',
      name: 'Amit Sharma',
      email: 'amit@campus.edu',
      joinDate: '2025-08-01',
    ),
    AdminUser(
      campusId: 'STU002',
      name: 'Priya Singh',
      email: 'priya@campus.edu',
      joinDate: '2025-08-03',
    ),
    AdminUser(
      campusId: 'STF001',
      name: 'Dr. Verma',
      email: 'verma@campus.edu',
      joinDate: '2025-07-15',
    ),
    AdminUser(
      campusId: 'STU003',
      name: 'Rahul Verma',
      email: 'rahul@campus.edu',
      joinDate: '2025-08-10',
    ),
    AdminUser(
      campusId: 'STF002',
      name: 'Ms. Patel',
      email: 'patel@campus.edu',
      joinDate: '2025-07-20',
    ),
  ];

  final List<AdminVendor> vendors = [
    AdminVendor(
      name: 'Ballu Bhai Canteen',
      status: 'Approved',
      contact: '9998887777',
    ),
    AdminVendor(
      name: 'Snack Express',
      status: 'Pending',
      contact: '8887776666',
    ),
    AdminVendor(
      name: 'Campus Cafe',
      status: 'Deactivated',
      contact: '7776665555',
    ),
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    _userSearchQuery.dispose();
    _vendorSearchQuery.dispose();
    super.dispose();
  }

  List<AdminUser> getFilteredUsers(String query) {
    if (query.isEmpty) return users;
    return users
        .where(
          (u) =>
              u.campusId.toLowerCase().contains(query) ||
              u.name.toLowerCase().contains(query) ||
              u.email.toLowerCase().contains(query),
        )
        .toList();
  }

  List<AdminVendor> getFilteredVendors(String query) {
    if (query.isEmpty) return vendors;
    return vendors
        .where(
          (v) =>
              v.name.toLowerCase().contains(query) ||
              v.contact.toLowerCase().contains(query) ||
              v.status.toLowerCase().contains(query),
        )
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Admin Panel'),
        backgroundColor: _primaryColor,
        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(text: 'Students/Staff'),
            Tab(text: 'Vendors'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [_buildUsersTab(), _buildVendorsTab()],
      ),
    );
  }

  Widget _buildSearchField({
    required String hintText,
    required ValueNotifier<String> queryNotifier,
  }) {
    return TextField(
      decoration: InputDecoration(
        hintText: hintText,
        prefixIcon: const Icon(Icons.search, color: _primaryColor),
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(_cardBorderRadius),
          borderSide: BorderSide.none,
        ),
      ),
      onChanged: (value) => queryNotifier.value = value.toLowerCase(),
    );
  }

  Widget _buildUsersTab() {
    return Padding(
      padding: _contentPadding,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildSearchField(
            hintText: 'Search users...',
            queryNotifier: _userSearchQuery,
          ),
          const SizedBox(height: 18),
          Expanded(
            child: ValueListenableBuilder<String>(
              valueListenable: _userSearchQuery,
              builder: (context, query, child) {
                final filteredUsers = getFilteredUsers(query);
                return SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: DataTable(
                    columns: const [
                      DataColumn(label: Text('Campus ID')),
                      DataColumn(label: Text('Name')),
                      DataColumn(label: Text('Email')),
                      DataColumn(label: Text('Join Date')),
                    ],
                    rows: filteredUsers
                        .map(
                          (u) => DataRow(
                            cells: [
                              DataCell(Text(u.campusId)),
                              DataCell(Text(u.name)),
                              DataCell(Text(u.email)),
                              DataCell(Text(u.joinDate)),
                            ],
                          ),
                        )
                        .toList(),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildVendorsTab() {
    return Padding(
      padding: _contentPadding,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildSearchField(
            hintText: 'Search vendors...',
            queryNotifier: _vendorSearchQuery,
          ),
          const SizedBox(height: 18),
          Expanded(
            child: ValueListenableBuilder<String>(
              valueListenable: _vendorSearchQuery,
              builder: (context, query, child) {
                final filteredVendors = getFilteredVendors(query);
                return SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: DataTable(
                    columns: const [
                      DataColumn(label: Text('Name')),
                      DataColumn(label: Text('Approval Status')),
                      DataColumn(label: Text('Contact')),
                      DataColumn(label: Text('Actions')),
                    ],
                    rows: filteredVendors
                        .map((v) => _buildVendorRow(v))
                        .toList(),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  DataRow _buildVendorRow(AdminVendor v) {
    return DataRow(
      cells: [
        DataCell(Text(v.name)),
        DataCell(Text(v.status)),
        DataCell(Text(v.contact)),
        DataCell(
          Row(
            children: [
              if (v.status != 'Approved')
                ElevatedButton(
                  onPressed: () {
                    // TODO: Implement approve logic
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    foregroundColor: Colors.white,
                    minimumSize: const Size(80, 32),
                  ),
                  child: const Text('Approve'),
                ),
              if (v.status == 'Approved')
                ElevatedButton(
                  onPressed: () {
                    // TODO: Implement deactivate logic
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red,
                    foregroundColor: Colors.white,
                    minimumSize: const Size(80, 32),
                  ),
                  child: const Text('Deactivate'),
                ),
              const SizedBox(width: 8),
              ElevatedButton(
                onPressed: () {
                  // TODO: Implement view profile logic
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: _primaryColor,
                  foregroundColor: Colors.white,
                  minimumSize: const Size(80, 32),
                ),
                child: const Text('View Profile'),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
