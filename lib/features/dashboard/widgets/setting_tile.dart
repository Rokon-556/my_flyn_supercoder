import 'package:flutter/material.dart';

class SettingTile extends StatelessWidget {
  final String title;
  final VoidCallback onTap;
  final bool showDivider;
  final Color? textColor;

  const SettingTile({
    super.key,
    required this.title,
    required this.onTap,
    this.showDivider = true,
    this.textColor,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        ListTile(
          title: Text(
            title,
            style: TextStyle(color: textColor),
          ),
          trailing: const Icon(Icons.chevron_right),
          onTap: onTap,
        ),
        if (showDivider)
          const Divider(height: 1),
      ],
    );
  }
}