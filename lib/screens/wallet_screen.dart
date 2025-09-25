import 'package:flutter/material.dart';
import 'wallet_topup_screen.dart';

// --- Model for Transaction Data ---
class Transaction {
  final String title;
  final String date;
  final double amount;
  final bool isCredit; // true for top-up, false for debit/purchase

  Transaction({
    required this.title,
    required this.date,
    required this.amount,
    required this.isCredit,
  });
}

class WalletScreen extends StatefulWidget {
  const WalletScreen({Key? key}) : super(key: key);

  @override
  State<WalletScreen> createState() => _WalletScreenState();
}

class _WalletScreenState extends State<WalletScreen> {
  // --- Dummy Data ---
  final double _walletBalance = 450.50;
  final List<Transaction> _transactions = [
    Transaction(
      title: 'Order at Ballu Bhai Canteen',
      date: '24 Sep 2025',
      amount: 120.00,
      isCredit: false,
    ),
    Transaction(
      title: 'Wallet Top-up',
      date: '23 Sep 2025',
      amount: 500.00,
      isCredit: true,
    ),
    Transaction(
      title: 'Purchase at Snack Express',
      date: '22 Sep 2025',
      amount: 75.50,
      isCredit: false,
    ),
    Transaction(
      title: 'Order at Campus Cafe',
      date: '21 Sep 2025',
      amount: 55.00,
      isCredit: false,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Wallet'),
        backgroundColor: const Color(0xFF1565C0),
      ),
      body: Column(
        children: [
          _buildBalanceCard(),
          _buildSectionHeader('Recent Transactions'),
          Expanded(child: _buildTransactionList()),
        ],
      ),
    );
  }

  Widget _buildBalanceCard() {
    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF1565C0), Color(0xFF1E88E5)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        children: [
          const Text(
            'Current Balance',
            style: TextStyle(color: Colors.white70, fontSize: 16),
          ),
          const SizedBox(height: 8),
          Text(
            '₹${_walletBalance.toStringAsFixed(2)}',
            style: const TextStyle(
              color: Colors.white,
              fontSize: 40,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 24),
          ElevatedButton.icon(
            icon: const Icon(
              Icons.add_circle_outline,
              color: Color(0xFF1565C0),
            ),
            label: const Text(
              'Add Money',
              style: TextStyle(
                color: Color(0xFF1565C0),
                fontWeight: FontWeight.bold,
              ),
            ),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => WalletTopUpScreen()),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 12),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold,
          color: Colors.black87,
        ),
      ),
    );
  }

  Widget _buildTransactionList() {
    return ListView.separated(
      itemCount: _transactions.length,
      separatorBuilder: (context, index) =>
          const Divider(indent: 16, endIndent: 16),
      itemBuilder: (context, index) {
        final txn = _transactions[index];
        return ListTile(
          leading: Icon(
            txn.isCredit ? Icons.arrow_downward : Icons.arrow_upward,
            color: txn.isCredit ? Colors.green : Colors.red,
          ),
          title: Text(
            txn.title,
            style: const TextStyle(fontWeight: FontWeight.w500),
          ),
          subtitle: Text(txn.date),
          trailing: Text(
            '${txn.isCredit ? '+' : '-'}₹${txn.amount.toStringAsFixed(2)}',
            style: TextStyle(
              color: txn.isCredit ? Colors.green : Colors.red,
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),
        );
      },
    );
  }
}
