// lib/widgets/chat/quick_reply_chip.dart
import 'package:flutter/material.dart';

class QuickReplyChip extends StatelessWidget {
  final String label;
  final VoidCallback onTap;
  final Color? color;

  const QuickReplyChip({
    super.key,
    required this.label,
    required this.onTap,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    final chipColor = color ?? Colors.blue;

    return Container(
      margin: const EdgeInsets.only(right: 8),
      child: Material(
        elevation: 0,
        borderRadius: BorderRadius.circular(25),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(25),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
            decoration: BoxDecoration(
              color: chipColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(25),
              border: Border.all(
                color: chipColor.withOpacity(0.3),
                width: 0.5,
              ),
            ),
            child: Text(
              label,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w500,
                color: chipColor,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
