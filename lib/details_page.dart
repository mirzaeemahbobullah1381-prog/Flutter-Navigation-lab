import 'package:flutter/material.dart';
import 'feedback_page.dart';

class DetailsPage extends StatelessWidget {
  final int heartRate;

  const DetailsPage({super.key, required this.heartRate});

  void _goToFeedbackPage(BuildContext context) async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const FeedbackPage()),
    );

    if (result != null && context.mounted) {
      Navigator.pop(context, result);
    }
  }

  @override
  Widget build(BuildContext context) {
    String status;
    Color statusColor;

    if (heartRate < 60) {
      status = 'Low';
      statusColor = Colors.orange;
    } else if (heartRate <= 100) {
      status = 'Normal';
      statusColor = Colors.green;
    } else {
      status = 'High';
      statusColor = Colors.red;
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Heart Rate Details'),
        backgroundColor: Colors.blue,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Card(
            elevation: 5,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15),
            ),
            child: Padding(
              padding: const EdgeInsets.all(30.0),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.info_outline,
                    size: 60,
                    color: Colors.blue.shade300,
                  ),
                  const SizedBox(height: 20),
                  const Text(
                    'Detailed Analysis',
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 20),
                  Text(
                    'Heart Rate: $heartRate BPM',
                    style: const TextStyle(fontSize: 18),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text('Status: ', style: TextStyle(fontSize: 18)),
                      Text(
                        status,
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: statusColor,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 30),
                  ElevatedButton(
                    onPressed: () => _goToFeedbackPage(context),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue,
                      foregroundColor: Colors.white,
                    ),
                    child: const Text('Give Feedback'),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
