import 'package:flutter/material.dart';

class ActivityLogItem {
  final String initials;
  final String customerName;
  final String actionText;
  final String timeLabel;
  final Color bgColor;
  final Color textColor;

  ActivityLogItem({
    required this.initials,
    required this.customerName,
    required this.actionText,
    required this.timeLabel,
    required this.bgColor,
    required this.textColor,
  });
}
