import 'package:flutter/material.dart';
import 'heart_rate_page.dart';

void main() {
  runApp(
    const MaterialApp(debugShowCheckedModeBanner: false, home: DashboardPage()),
  );
}

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  String _feedbackResult = 'No feedback yet';

  void _goToHeartRatePage() async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const HeartRatePage()),
    );

    if (result != null && mounted) {
      setState(() {
        _feedbackResult = result as String;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Health Monitor Dashboard'),
        backgroundColor: Colors.teal,
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.favorite, size: 80, color: Colors.red),
            const SizedBox(height: 20),
            const Text(
              'Smart Health Monitor',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            const Text(
              'Track your health metrics',
              style: TextStyle(fontSize: 16, color: Colors.grey),
            ),
            const SizedBox(height: 30),
            ElevatedButton.icon(
              onPressed: _goToHeartRatePage,
              icon: const Icon(Icons.monitor_heart),
              label: const Text('Check Heart Rate'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.teal,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(
                  horizontal: 30,
                  vertical: 15,
                ),
              ),
            ),
            const SizedBox(height: 30),
            const Divider(),
            const Text(
              'Last Feedback:',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Text(
              _feedbackResult,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: _feedbackResult == 'Good' ? Colors.green : Colors.red,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
