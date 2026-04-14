import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:music_beats/export/export.dart';

/// Reusable action button for profile screen
class ProfileActionButton extends StatelessWidget {
  const ProfileActionButton({
    required this.label,
    required this.icon,
    required this.onPressed,
    this.backgroundColor,
    this.textColor,
    this.iconColor,
    this.isLoading = false,
    super.key,
  });
  final String label;
  final IconData icon;
  final VoidCallback onPressed;
  final Color? backgroundColor;
  final Color? textColor;
  final Color? iconColor;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final bgColor = backgroundColor ?? theme.colorScheme.primary;

    return GestureDetector(
      onTap: isLoading ? null : onPressed,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 12.h),
        decoration: BoxDecoration(
          color: bgColor.withValues(alpha: 0.15),
          border: Border.all(
            color: bgColor.withValues(alpha: 0.3),
          ),
          borderRadius: BorderRadius.circular(12.r),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (!isLoading)
              Icon(
                icon,
                size: 18.sp,
                color: bgColor,
              ),
            if (!isLoading) SizedBox(width: 8.w),
            if (isLoading)
              SizedBox(
                width: 16.w,
                height: 16.h,
                child: CircularProgressIndicator(
                  strokeWidth: 2.w,
                  valueColor: AlwaysStoppedAnimation<Color>(bgColor),
                ),
              ),
            if (isLoading) SizedBox(width: 8.w),
            Text(
              label,
              style: theme.textTheme.labelLarge?.copyWith(
                color: bgColor,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
