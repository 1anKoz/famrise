import 'package:flutter/material.dart';

class CoupleConversationsPage extends StatelessWidget {
  const CoupleConversationsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Couple Conversations'),
      ),
      body: const Center(
        child: Text(
          'This is the Couple Conversations Page',
          style: TextStyle(fontSize: 24),
        ),
      ),
    );
  }
}
