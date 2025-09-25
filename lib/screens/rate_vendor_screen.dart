import 'package:flutter/material.dart';

class RateVendorScreen extends StatefulWidget {
  final Map<String, dynamic>? order;
  RateVendorScreen({Key? key, this.order}) : super(key: key);

  @override
  State<RateVendorScreen> createState() => _RateVendorScreenState();
}

class _RateVendorScreenState extends State<RateVendorScreen> {
  int rating = 0;
  final TextEditingController feedbackController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Rate Vendor & Food')),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'How was your experience?',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 18),
            Row(
              children: List.generate(
                5,
                (i) => IconButton(
                  icon: Icon(
                    Icons.star,
                    color: i < rating ? Colors.amber : Colors.grey[300],
                    size: 32,
                  ),
                  onPressed: () {
                    setState(() {
                      rating = i + 1;
                    });
                  },
                ),
              ),
            ),
            const SizedBox(height: 18),
            TextField(
              controller: feedbackController,
              maxLines: 3,
              decoration: InputDecoration(hintText: 'Write your feedback...'),
            ),
            const Spacer(),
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
                  // Submit rating logic
                  Navigator.pop(context);
                },
                child: Text('Submit', style: TextStyle(fontSize: 16)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
