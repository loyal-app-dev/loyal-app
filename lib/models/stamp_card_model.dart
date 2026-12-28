import 'package:flutter/material.dart';

class StampCardModel {
  final String id;
  final String shopName;
  final String rewardTitle;
  final String ruleText;
  int currentStamps;
  final int maxStamps;
  final int columnsPerRow;
  final String expiresDate;
  final IconData icon;
  final Color themeColor;
  final Color cardTint;
  final Color iconBgColor;

  StampCardModel({
    required this.id,
    required this.shopName,
    required this.rewardTitle,
    required this.ruleText,
    required this.currentStamps,
    required this.maxStamps,
    required this.columnsPerRow,
    required this.expiresDate,
    required this.icon,
    required this.themeColor,
    required this.cardTint,
    required this.iconBgColor,
  });
}
