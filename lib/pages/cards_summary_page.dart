import 'package:flutter/material.dart';

//TODO: Create a proper summary page
class CardsSummaryPage extends StatelessWidget {
  const CardsSummaryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Summary')),
      body: const Center(child: Text('You have finished the deck!')),
    );
  }
}
