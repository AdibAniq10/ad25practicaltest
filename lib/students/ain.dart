import 'package:flutter/material.dart';

class AinAbdulPage extends StatelessWidget {
  const AinAbdulPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Ain Abdul'),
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
            const Text('Ain Abdul', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            const Text('Class: 5B', style: TextStyle(color: Colors.grey)),
            const Divider(height: 30, thickness: 1),
            _buildDetail(Icons.badge, 'ID Number', 'S002'),
            _buildDetail(Icons.email, 'Email', 'ain@example.com'),
            _buildDetail(Icons.phone, 'Phone', '+60198765432'),
            _buildDetail(Icons.person_outline, 'Advisor', 'Ms. Nurul'),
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
