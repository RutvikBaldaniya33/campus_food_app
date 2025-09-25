import 'package:flutter/material.dart';

class VendorManagementScreen extends StatefulWidget {
  @override
  State<VendorManagementScreen> createState() => _VendorManagementScreenState();
}

class _VendorManagementScreenState extends State<VendorManagementScreen> {
  List<Map<String, dynamic>> vendors = [
    {
      'name': 'Ballu Bhai Canteen',
      'status': 'Pending',
      'date': '2025-09-20',
      'kyc': ['Aadhaar.pdf', 'PAN.pdf'],
      'profile': {
        'owner': 'Ballu Bhai',
        'phone': '9876543210',
        'address': 'Main Hall',
      },
    },
    {
      'name': 'Snack Express',
      'status': 'Approved',
      'date': '2025-09-18',
      'kyc': ['Aadhaar.pdf', 'GST.pdf'],
      'profile': {
        'owner': 'Ramesh Singh',
        'phone': '9123456780',
        'address': 'Food Court',
      },
    },
    {
      'name': 'Campus Cafe',
      'status': 'Rejected',
      'date': '2025-09-15',
      'kyc': ['Aadhaar.pdf'],
      'profile': {
        'owner': 'Sneha Patel',
        'phone': '9988776655',
        'address': 'Library',
      },
    },
  ];

  void _showVendorDetails(Map<String, dynamic> vendor) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('${vendor['name']} Details'),
        content: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Owner: ${vendor['profile']['owner']}'),
              Text('Phone: ${vendor['profile']['phone']}'),
              Text('Address: ${vendor['profile']['address']}'),
              SizedBox(height: 12),
              Text(
                'KYC Documents:',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              ...vendor['kyc'].map<Widget>(
                (doc) => ListTile(
                  leading: Icon(Icons.picture_as_pdf, color: Colors.red),
                  title: Text(doc),
                  onTap: () {}, // Open document logic
                ),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Close'),
          ),
        ],
      ),
    );
  }

  void _showEditProfileDialog(int index) {
    final vendor = vendors[index];
    final ownerController = TextEditingController(text: vendor['profile']['owner']);
    final phoneController = TextEditingController(text: vendor['profile']['phone']);
    final addressController = TextEditingController(text: vendor['profile']['address']);

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Edit ${vendor['name']} Profile'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: ownerController,
                decoration: InputDecoration(labelText: 'Owner Name'),
              ),
              TextField(
                controller: phoneController,
                decoration: InputDecoration(labelText: 'Phone Number'),
                keyboardType: TextInputType.phone,
              ),
              TextField(
                controller: addressController,
                decoration: InputDecoration(labelText: 'Address'),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              // This is the correct way to update the state within a dialog
              // by calling setState in the parent class.
              setState(() {
                vendors[index]['profile']['owner'] = ownerController.text;
                vendors[index]['profile']['phone'] = phoneController.text;
                vendors[index]['profile']['address'] = addressController.text;
              });
              Navigator.pop(context);
            },
            child: Text('Save'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Vendor Management')),
      body: Padding(
        padding: const EdgeInsets.all(32.0),
        child: SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: DataTable(
            columns: const [
              DataColumn(label: Text('Vendor Name')),
              DataColumn(label: Text('Status')),
              DataColumn(label: Text('Registration Date')),
              DataColumn(label: Text('Actions')),
            ],
            rows: vendors
                .asMap()
                .entries
                .map(
                  (entry) {
                    final index = entry.key;
                    final vendor = entry.value;
                    return DataRow(
                      cells: [
                        DataCell(Text(vendor['name'])),
                        DataCell(
                          Text(
                            vendor['status'],
                            style: TextStyle(
                              color: vendor['status'] == 'Approved'
                                  ? Colors.green
                                  : vendor['status'] == 'Rejected'
                                      ? Colors.red
                                      : Colors.orange,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        DataCell(Text(vendor['date'])),
                        DataCell(
                          Row(
                            children: [
                              TextButton(
                                onPressed: () => _showVendorDetails(vendor),
                                child: Text('View Details'),
                              ),
                              if (vendor['status'] == 'Pending') ...[
                                TextButton(
                                  onPressed: () {
                                    setState(() {
                                      vendor['status'] = 'Approved';
                                    });
                                  },
                                  child: Text('Approve'),
                                ),
                                TextButton(
                                  onPressed: () {
                                    setState(() {
                                      vendor['status'] = 'Rejected';
                                    });
                                  },
                                  child: Text('Reject'),
                                ),
                              ] else if (vendor['status'] == 'Approved') ...[
                                TextButton(
                                  onPressed: () => _showEditProfileDialog(index),
                                  child: Text('Edit Profile'),
                                ),
                              ],
                            ],
                          ),
                        ),
                      ],
                    );
                  },
                )
                .toList(),
          ),
        ),
      ),
    );
  }
}