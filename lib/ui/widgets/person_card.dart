import 'package:flutter/material.dart';
import '../../../data/model/person.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/theme/category_colors.dart';

class PersonCard extends StatelessWidget {
  final Person person;
  final VoidCallback onTap;
  final VoidCallback? onLongPress;
  final bool isReorderMode;
  final int index;

  const PersonCard({
    super.key,
    required this.person,
    required this.onTap,
    this.onLongPress,
    this.isReorderMode = false,
    this.index = 0,
  });

  @override
  Widget build(BuildContext context) {
    // Calculate D-Day
    String? dDayString;
    final now = DateTime.now();

    // Find the closest upcoming anniversary
    // Simplified logic: just check the first one or iterate
    // For this specific requirement, we'll just look for any valid anniversary
    for (var ann in person.anniversaries) {
      final thisYearDate = DateTime(now.year, ann.date.month, ann.date.day);
      var diff = thisYearDate.difference(now).inDays;

      // If passed this year, check next year
      if (diff < 0) {
        final nextYearDate = DateTime(
          now.year + 1,
          ann.date.month,
          ann.date.day,
        );
        diff = nextYearDate.difference(now).inDays;
      }

      if (diff >= 0 && diff <= 30) {
        // Show D-Day if within 30 days
        dDayString = 'D-$diff';
        if (diff == 0) dDayString = 'D-Day';
        break;
      }
    }

    return GestureDetector(
      onTap: onTap,
      onLongPress: onLongPress,
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.03),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            // Color Dot
            Container(
              width: 10,
              height: 10,
              decoration: BoxDecoration(
                color: getCategoryColor(person.relationship),
                shape: BoxShape.circle,
              ),
            ),
            const SizedBox(width: 12),

            // Name
            Expanded(
              child: Text(
                person.name,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  color: AppColors.black,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),

            // D-Day Badge
            if (dDayString != null) ...[
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: AppColors.lavender.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  dDayString,
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: AppColors.lavender,
                  ),
                ),
              ),
            ],

            // Reorder Handle
            if (isReorderMode)
              ReorderableDragStartListener(
                index: index,
                child: const Padding(
                  padding: EdgeInsets.only(left: 16),
                  child: Icon(Icons.drag_handle, color: AppColors.grey),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
