import 'package:famrise/shared/core/enums/mode.dart';
import 'package:flutter/material.dart';

class CustomNotification {
  final String title;
  final String message;
  final DateTime timestamp;
  final IconData icon;
  final Mode mode;

  CustomNotification(
      {required this.title,
      required this.message,
      required this.timestamp,
      required this.icon,
      required this.mode});
}
