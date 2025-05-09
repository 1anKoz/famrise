import 'package:flutter/material.dart';

class MenuItem {
  final String name;
  final String coverUrl;
  final VoidCallback onTap;

  MenuItem({
    required this.name,
    required this.coverUrl,
    required this.onTap,
  });
}
