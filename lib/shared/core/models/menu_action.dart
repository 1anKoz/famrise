import 'package:flutter/material.dart';

class MenuItem {
  String name;
  String coverUrl;
  Widget targetPage;
  //TODO: Add action property that will define what action will be executed when the action is clicked

  MenuItem(
      {required this.name, required this.coverUrl, required this.targetPage});
}
