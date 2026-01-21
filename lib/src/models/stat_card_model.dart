
import 'package:flutter/material.dart';

class StatCardModel {
  final String iconPath;
  final Color iconColor;
  final String title;
  final String value;
  final String change;
  final bool isPositive;
  final Color backgroundColor;
  final Color? borderColor;

  StatCardModel({
    required this.iconPath,
    required this.iconColor,
    required this.title,
    required this.value,
    required this.change,
    required this.isPositive,
    required this.backgroundColor,
    this.borderColor,
  });
}