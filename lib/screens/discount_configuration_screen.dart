import 'package:flutter/material.dart';

class DiscountConfigurationScreen extends StatefulWidget {
  @override
  State<DiscountConfigurationScreen> createState() =>
      _DiscountConfigurationScreenState();
}

class _DiscountConfigurationScreenState
    extends State<DiscountConfigurationScreen> {
  List<Map<String, dynamic>> discounts = [
    {
      'type': 'Flat',
      'value': 10,
      'condition': 'On orders above ₹100',
      'start': DateTime(2025, 9, 20),
      'end': DateTime(2025, 9, 30),
      'desc': 'Flat ₹10 Off on orders above ₹100',
    },
    {
      'type': 'Percentage',
      'value': 10,
      'condition': 'On Combo Meals',
      'start': DateTime(2025, 9, 18),
      'end': DateTime(2025, 9, 25),
      'desc': '10% off on Combo Meals',
    },
  ];

  void _openDiscountForm([int? index]) {
    final isNew = index == null;
    final discount = isNew
        ? {
            'type': 'Flat',
            'value': 0,
            'condition': '',
            'start': DateTime.now(),
            'end': DateTime.now().add(Duration(days: 7)),
          }
        : Map<String, dynamic>.from(discounts[index]);
    final typeOptions = ['Flat', 'Percentage', 'Combo'];
    String type = discount['type'];
    final valueController = TextEditingController(
      text: discount['value'].toString(),
    );
    final conditionController = TextEditingController(
      text: discount['condition'],
    );
    DateTime startDate = discount['start'];
    DateTime endDate = discount['end'];
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text(isNew ? 'Create New Discount' : 'Edit Discount'),
          content: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                DropdownButtonFormField<String>(
                  value: type,
                  items: typeOptions
                      .map((t) => DropdownMenuItem(value: t, child: Text(t)))
                      .toList(),
                  onChanged: (val) {
                    setState(() {
                      type = val!;
                    });
                  },
                  decoration: InputDecoration(labelText: 'Discount Type'),
                ),
                TextField(
                  controller: valueController,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(labelText: 'Value'),
                ),
                TextField(
                  controller: conditionController,
                  decoration: InputDecoration(labelText: 'Conditions'),
                ),
                SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: ListTile(
                        title: Text(
                          'Start Date: ${startDate.year}-${startDate.month}-${startDate.day}',
                        ),
                        trailing: Icon(Icons.calendar_today),
                        onTap: () async {
                          final picked = await showDatePicker(
                            context: context,
                            initialDate: startDate,
                            firstDate: DateTime(2020),
                            lastDate: DateTime(2030),
                          );
                          if (picked != null)
                            setState(() {
                              startDate = picked;
                            });
                        },
                      ),
                    ),
                    Expanded(
                      child: ListTile(
                        title: Text(
                          'End Date: ${endDate.year}-${endDate.month}-${endDate.day}',
                        ),
                        trailing: Icon(Icons.calendar_today),
                        onTap: () async {
                          final picked = await showDatePicker(
                            context: context,
                            initialDate: endDate,
                            firstDate: DateTime(2020),
                            lastDate: DateTime(2030),
                          );
                          if (picked != null)
                            setState(() {
                              endDate = picked;
                            });
                        },
                      ),
                    ),
                  ],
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
                final newDiscount = {
                  'type': type,
                  'value': int.tryParse(valueController.text) ?? 0,
                  'condition': conditionController.text,
                  'start': startDate,
                  'end': endDate,
                  'desc': type == 'Flat'
                      ? 'Flat ₹${valueController.text} Off ${conditionController.text.isNotEmpty ? 'on ' + conditionController.text : ''}'
                      : type == 'Percentage'
                      ? '${valueController.text}% off ${conditionController.text.isNotEmpty ? 'on ' + conditionController.text : ''}'
                      : 'Combo Discount',
                };
                setState(() {
                  if (isNew) {
                    discounts.add(newDiscount);
                  } else {
                    discounts[index] = newDiscount;
                  }
                });
                Navigator.pop(context);
              },
              child: Text(isNew ? 'Create Discount' : 'Save Changes'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Discount Configuration')),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          children: [
            Expanded(
              child: ListView.separated(
                itemCount: discounts.length,
                separatorBuilder: (_, __) => SizedBox(height: 16),
                itemBuilder: (context, index) {
                  final d = discounts[index];
                  return Card(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                    elevation: 2,
                    child: ListTile(
                      title: Text(
                        d['desc'],
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      subtitle: Text(
                        'Valid: ${d['start'].year}-${d['start'].month}-${d['start'].day} to ${d['end'].year}-${d['end'].month}-${d['end'].day}',
                      ),
                      trailing: IconButton(
                        icon: Icon(Icons.edit, color: Color(0xFF1976D2)),
                        onPressed: () {
                          _openDiscountForm(index);
                        },
                      ),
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
                label: Text(
                  'Create New Discount',
                  style: TextStyle(fontSize: 16),
                ),
                onPressed: () {
                  _openDiscountForm();
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
