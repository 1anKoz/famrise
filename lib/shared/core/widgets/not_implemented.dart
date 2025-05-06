import 'package:flutter/material.dart';

class NotImplemented extends StatelessWidget {
  const NotImplemented({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('This page is Not Implemented'),
      ),
      body: const Center(
        child: Text(
          'This is the Not Implemented Page',
          style: TextStyle(fontSize: 24),
        ),
      ),
    );
  }
}
