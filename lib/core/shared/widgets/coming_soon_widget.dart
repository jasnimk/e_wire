import 'package:flutter/material.dart';
import '../../config/app_text_styles.dart';
import '../../config/app_theme.dart';

class ComingSoonWidget extends StatelessWidget {
  final String? title;
  final String? message;
  final IconData? icon;

  const ComingSoonWidget({
    super.key,
    this.title,
    this.message,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: AppTheme.getPrimaryColor(context).withValues(alpha: 0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(
                icon ?? Icons.construction_outlined,
                size: 60,
                color: AppTheme.getPrimaryColor(context),
              ),
            ),
            const SizedBox(height: 20),
            Text(
              title ?? 'Coming Soon',
              textAlign: TextAlign.center,
              style: AppTextStyles.poppins(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              message ?? 'This feature is under development and will be available soon.',
              textAlign: TextAlign.center,
              style: AppTextStyles.poppins(
                fontSize: 13,
                color: Colors.grey[600],
              ),
            ),
          ],
        ),
      ),
    );
  }

  static void showDialog({
    required BuildContext context,
    String? title,
    String? message,
    IconData? icon,
  }) {
    showGeneralDialog(
      context: context,
      pageBuilder: (context, animation, secondaryAnimation) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: AppTheme.getPrimaryColor(context).withValues(alpha: 0.1),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    icon ?? Icons.construction_outlined,
                    size: 44,
                    color: AppTheme.getPrimaryColor(context),
                  ),
                ),
                const SizedBox(height: 14),
                Text(
                  title ?? 'Coming Soon',
                  textAlign: TextAlign.center,
                  style: AppTextStyles.poppins(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  message ?? 'This feature is under development and will be available soon.',
                  textAlign: TextAlign.center,
                  style: AppTextStyles.poppins(
                    fontSize: 12,
                    color: Colors.grey[600],
                  ),
                ),
                const SizedBox(height: 16),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () => Navigator.of(context).pop(),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppTheme.getPrimaryColor(context),
                      foregroundColor: Colors.white,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                      padding: const EdgeInsets.symmetric(vertical: 12),
                    ),
                    child: Text(
                      'Got it',
                      style: AppTextStyles.poppins(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
