import 'package:flutter/material.dart';
import '../../app/app_theme.dart';

class SegmentedTabs extends StatelessWidget {
  final TabController controller;
  final List<String> tabs;

  const SegmentedTabs({
    super.key,
    required this.controller,
    required this.tabs,
  });

  @override
  Widget build(BuildContext context) {
    return TabBar(
      controller: controller,
      tabs: tabs.map((tab) => Tab(text: tab)).toList(),
      labelStyle: const TextStyle(fontWeight: FontWeight.bold),
      unselectedLabelStyle: const TextStyle(fontWeight: FontWeight.normal),
      indicatorSize: TabBarIndicatorSize.label,
      dividerColor: Colors.transparent,
      padding: const EdgeInsets.symmetric(horizontal: AppTheme.spacing16),
    );
  }
}