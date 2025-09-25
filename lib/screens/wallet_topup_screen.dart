import 'package:flutter/material.dart';

class WalletTopUpScreen extends StatefulWidget {
  @override
  State<WalletTopUpScreen> createState() => _WalletTopUpScreenState();
}

class _WalletTopUpScreenState extends State<WalletTopUpScreen> {
  String? selectedMethod;
  final TextEditingController amountController = TextEditingController();
  final List<int> quickAmounts = [100, 200, 500];
  final List<Map<String, dynamic>> paymentMethods = [
    {
      'name': 'UPI',
      'logo': Icons.account_balance_wallet,
      'options': ['Google Pay', 'PhonePe'],
    },
    {'name': 'Net Banking', 'logo': Icons.language, 'options': []},
    {'name': 'Debit/Credit Card', 'logo': Icons.credit_card, 'options': []},
  ];

  void _showSuccessScreen(int amount) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Top-up Successful'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.check_circle, color: Colors.green, size: 48),
            SizedBox(height: 16),
            Text(
              '₹$amount added to your wallet!',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 8),
            Text('Transaction ID: TXN${DateTime.now().millisecondsSinceEpoch}'),
            SizedBox(height: 8),
            Text('Payment Method: $selectedMethod'),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Done'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Wallet Top-up')),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Select Payment Method',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 18),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: paymentMethods
                  .map(
                    (method) => GestureDetector(
                      onTap: () {
                        setState(() {
                          selectedMethod = method['name'];
                        });
                      },
                      child: Card(
                        color: selectedMethod == method['name']
                            ? Color(0xFF1976D2)
                            : Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                        elevation: 2,
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                            vertical: 18,
                            horizontal: 24,
                          ),
                          child: Column(
                            children: [
                              Icon(
                                method['logo'],
                                size: 32,
                                color: selectedMethod == method['name']
                                    ? Colors.white
                                    : Color(0xFF1976D2),
                              ),
                              SizedBox(height: 8),
                              Text(
                                method['name'],
                                style: TextStyle(
                                  color: selectedMethod == method['name']
                                      ? Colors.white
                                      : Color(0xFF1976D2),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  )
                  .toList(),
            ),
            if (selectedMethod != null) ...[
              SizedBox(height: 32),
              Text('Enter Amount', style: TextStyle(fontSize: 16)),
              SizedBox(height: 10),
              Row(
                children: quickAmounts
                    .map(
                      (amt) => Padding(
                        padding: const EdgeInsets.only(right: 12),
                        child: ChoiceChip(
                          label: Text('₹$amt'),
                          selected: amountController.text == amt.toString(),
                          onSelected: (selected) {
                            setState(() {
                              amountController.text = amt.toString();
                            });
                          },
                        ),
                      ),
                    )
                    .toList(),
              ),
              SizedBox(height: 12),
              TextField(
                controller: amountController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  hintText: 'Enter custom amount',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
              Spacer(),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Color(0xFF1976D2),
                    padding: EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  onPressed: () {
                    final amt = int.tryParse(amountController.text) ?? 0;
                    if (amt > 0) {
                      _showSuccessScreen(amt);
                    }
                  },
                  child: Text('Proceed to Pay', style: TextStyle(fontSize: 18)),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
