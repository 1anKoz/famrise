import 'package:flutter/material.dart';

class CustomNotification {
  final String title;
  final String message;
  final DateTime timestamp;
  final IconData icon;

  CustomNotification({
    required this.title,
    required this.message,
    required this.timestamp,
    required this.icon,
  });

  @override
  String toString() {
    return 'Notification(title: $title, message: $message, timestamp: $timestamp)';
  }
}
