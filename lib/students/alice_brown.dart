import 'package:flutter/material.dart';

class AliceBrownPage extends StatelessWidget {
  const AliceBrownPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Alice Brown'),
        backgroundColor: Colors.blue,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            const CircleAvatar(
              radius: 60,
              backgroundImage: AssetImage('assets/images/girl.png'),
            ),
            const SizedBox(height: 20),
            const Text('Alice Brown', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            const Text('Class: 7D', style: TextStyle(color: Colors.grey)),
            const Divider(height: 30, thickness: 1),
            _buildDetail(Icons.badge, 'ID Number', 'S012'),
            _buildDetail(Icons.email, 'Email', 'alice@example.com'),
            _buildDetail(Icons.phone, 'Phone', '+60178965432'),
            _buildDetail(Icons.person_outline, 'Advisor', 'Mr. John'),
          ],
        ),
      ),
    );
  }

  Widget _buildDetail(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Icon(icon, color: Colors.blue),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label, style: const TextStyle(color: Colors.grey)),
                Text(value, style: const TextStyle(fontWeight: FontWeight.bold)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
