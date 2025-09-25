import 'package:flutter/material.dart';

class TransactionSettlementReportsScreen extends StatefulWidget {
  @override
  _TransactionSettlementReportsScreenState createState() =>
      _TransactionSettlementReportsScreenState();
}

class _TransactionSettlementReportsScreenState
    extends State<TransactionSettlementReportsScreen> {
  // Dummy transaction data
  List<Map<String, dynamic>> transactions = [
    {
      'id': 'TXN001',
      'name': 'Amit Sharma',
      'type': 'Wallet Top-up',
      'amount': 500,
      'date': DateTime(2025, 9, 20),
      'status': 'Success',
      'userType': 'Student',
    },
    {
      'id': 'TXN002',
      'name': 'Vendor Cafe',
      'type': 'Order',
      'amount': 320,
      'date': DateTime(2025, 9, 21),
      'status': 'Settled',
      'userType': 'Vendor',
    },
    {
      'id': 'TXN003',
      'name': 'Priya Singh',
      'type': 'Refund',
      'amount': 120,
      'date': DateTime(2025, 9, 22),
      'status': 'Refunded',
      'userType': 'Student',
    },
    {
      'id': 'TXN004',
      'name': 'Vendor Snacks',
      'type': 'Order',
      'amount': 210,
      'date': DateTime(2025, 9, 23),
      'status': 'Pending',
      'userType': 'Vendor',
    },
  ];

  // Filters
  String selectedType = 'All';
  String selectedUserType = 'All';
  DateTimeRange? selectedDateRange;

  List<String> transactionTypes = ['All', 'Wallet Top-up', 'Order', 'Refund'];
  List<String> userTypes = ['All', 'Student', 'Vendor'];

  List<Map<String, dynamic>> get filteredTransactions {
    return transactions.where((txn) {
      bool typeMatch = selectedType == 'All' || txn['type'] == selectedType;
      bool userTypeMatch =
          selectedUserType == 'All' || txn['userType'] == selectedUserType;
      bool dateMatch =
          selectedDateRange == null ||
          (txn['date'].isAfter(
                selectedDateRange!.start.subtract(Duration(days: 1)),
              ) &&
              txn['date'].isBefore(
                selectedDateRange!.end.add(Duration(days: 1)),
              ));
      return typeMatch && userTypeMatch && dateMatch;
    }).toList();
  }

  void _pickDateRange() async {
    DateTimeRange? picked = await showDateRangePicker(
      context: context,
      firstDate: DateTime(2025, 1, 1),
      lastDate: DateTime(2025, 12, 31),
      initialDateRange: selectedDateRange,
    );
    if (picked != null) {
      setState(() {
        selectedDateRange = picked;
      });
    }
  }

  void _exportCSV() {
    // Stub: Show dialog for export
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text('Export'),
        content: Text('Export to CSV/Excel is not implemented in demo.'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: Text('OK')),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Transaction & Settlement Reports')),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Wrap(
              spacing: 16,
              runSpacing: 8,
              children: [
                DropdownButton<String>(
                  value: selectedType,
                  items: transactionTypes
                      .map(
                        (type) =>
                            DropdownMenuItem(value: type, child: Text(type)),
                      )
                      .toList(),
                  onChanged: (val) => setState(() => selectedType = val!),
                  hint: Text('Transaction Type'),
                ),
                DropdownButton<String>(
                  value: selectedUserType,
                  items: userTypes
                      .map(
                        (type) =>
                            DropdownMenuItem(value: type, child: Text(type)),
                      )
                      .toList(),
                  onChanged: (val) => setState(() => selectedUserType = val!),
                  hint: Text('User Type'),
                ),
                ElevatedButton.icon(
                  icon: Icon(Icons.date_range),
                  label: Text(
                    selectedDateRange == null
                        ? 'Select Date Range'
                        : '${selectedDateRange!.start.toString().substring(0, 10)} - ${selectedDateRange!.end.toString().substring(0, 10)}',
                  ),
                  onPressed: _pickDateRange,
                ),
                ElevatedButton.icon(
                  icon: Icon(Icons.download),
                  label: Text('Export CSV/Excel'),
                  onPressed: _exportCSV,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                  ),
                ),
              ],
            ),
            SizedBox(height: 20),
            Expanded(
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: DataTable(
                  columns: [
                    DataColumn(label: Text('Transaction ID')),
                    DataColumn(label: Text('User/Vendor Name')),
                    DataColumn(label: Text('Type')),
                    DataColumn(label: Text('Amount')),
                    DataColumn(label: Text('Date')),
                    DataColumn(label: Text('Status')),
                  ],
                  rows: filteredTransactions.map((txn) {
                    return DataRow(
                      cells: [
                        DataCell(Text(txn['id'])),
                        DataCell(Text(txn['name'])),
                        DataCell(Text(txn['type'])),
                        DataCell(Text('₹${txn['amount']}')),
                        DataCell(
                          Text('${txn['date'].toString().substring(0, 10)}'),
                        ),
                        DataCell(
                          Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: txn['status'] == 'Success'
                                  ? Colors.green[100]
                                  : txn['status'] == 'Pending'
                                  ? Colors.orange[100]
                                  : txn['status'] == 'Refunded'
                                  ? Colors.red[100]
                                  : Colors.blue[100],
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Text(
                              txn['status'],
                              style: TextStyle(
                                color: txn['status'] == 'Success'
                                    ? Colors.green
                                    : txn['status'] == 'Pending'
                                    ? Colors.orange
                                    : txn['status'] == 'Refunded'
                                    ? Colors.red
                                    : Colors.blue,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      ],
                    );
                  }).toList(),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
