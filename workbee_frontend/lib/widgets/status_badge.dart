import 'package:flutter/material.dart';
import 'package:workbee_frontend/constants/app_colors.dart';

/// Simple colored badge for a status string (e.g. NOT_STARTED, IN_PROGRESS,
/// COMPLETED, PENDING, ACCEPTED, REJECTED, APPROVED, SUBMITTED).
class StatusBadge extends StatelessWidget {
  final String status;

  const StatusBadge({super.key, required this.status});

  Color _color(String s) {
    switch (s.toUpperCase()) {
      case 'NOT_STARTED':
        return AppColors.mutedText;
      case 'IN_PROGRESS':
        return AppColors.primaryBlue;
      case 'COMPLETED':
        return AppColors.successGreen;
      case 'SUBMITTED':
        return AppColors.beeGold;
      case 'APPROVED':
        return AppColors.successGreen;
      case 'PENDING':
        return AppColors.beeGold;
      case 'SHORTLISTED':
        return AppColors.beeGold;
      case 'ACCEPTED':
        return AppColors.successGreen;
      case 'REJECTED':
        return AppColors.errorRed;
      case 'CHANGES_REQUESTED':
        return AppColors.beeGold;
      default:
        return AppColors.borderColor;
    }
  }

  @override
  Widget build(BuildContext context) {
    final s = status.toUpperCase();
    final color = _color(s);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.25),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: color),
      ),
      child: Text(
        s.replaceAll('_', ' '),
        style: TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w700,
          color: color,
        ),
      ),
    );
  }
}
