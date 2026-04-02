part of 'common.dart';

class CustomSnackbarWidget {
  static void showTopSnackbar({
    required BuildContext context,
    required String message,
    String? title,
    Color? backgroundColor,
    Color? textColor,
    Duration duration = const Duration(seconds: 3),
    IconData? icon,
    Color? iconColor,
  }) {
    final theme = Theme.of(context);
    final overlay = Overlay.of(context);

    final overlayEntry = OverlayEntry(
      builder: (context) => _TopSnackbarWidget(
        message: message,
        title: title,
        backgroundColor: backgroundColor ?? theme.colorScheme.surface,
        textColor: textColor ?? theme.colorScheme.onSurface,
        duration: duration,
        icon: icon,
        iconColor: iconColor,
      ),
    );

    overlay.insert(overlayEntry);
    Future.delayed(duration, overlayEntry.remove);
  }

  static void showSuccessSnackbar({
    required BuildContext context,
    required String message,
    String? title = 'Success',
  }) {
    showTopSnackbar(
      context: context,
      message: message,
      title: title,
      backgroundColor: Colors.green.withValues(alpha: 0.85),
      textColor: Colors.white,
      icon: Icons.check_circle_outline,
      iconColor: Colors.white,
    );
  }

  static void showErrorSnackbar({
    required BuildContext context,
    required String message,
    String? title = 'Error',
  }) {
    showTopSnackbar(
      context: context,
      message: message,
      title: title,
      backgroundColor: Colors.red.withValues(alpha: 0.85),
      textColor: Colors.white,
      icon: Icons.error_outline,
      iconColor: Colors.white,
    );
  }

  static void showWarningSnackbar({
    required BuildContext context,
    required String message,
    String? title = 'Warning',
  }) {
    showTopSnackbar(
      context: context,
      message: message,
      title: title,
      backgroundColor: Colors.orange.withValues(alpha: 0.85),
      textColor: Colors.white,
      icon: Icons.warning_outlined,
      iconColor: Colors.white,
    );
  }

  static void showInfoSnackbar({
    required BuildContext context,
    required String message,
    String? title = 'Info',
  }) {
    showTopSnackbar(
      context: context,
      message: message,
      title: title,
      backgroundColor: Colors.blue.withValues(alpha: 0.85),
      textColor: Colors.white,
      icon: Icons.info_outline,
      iconColor: Colors.white,
    );
  }
}

class _TopSnackbarWidget extends StatefulWidget {
  const _TopSnackbarWidget({
    required this.message,
    required this.title,
    required this.backgroundColor,
    required this.textColor,
    required this.duration,
    required this.icon,
    required this.iconColor,
  });

  final String message;
  final String? title;
  final Color backgroundColor;
  final Color textColor;
  final Duration duration;
  final IconData? icon;
  final Color? iconColor;

  @override
  State<_TopSnackbarWidget> createState() => _TopSnackbarWidgetState();
}

class _TopSnackbarWidgetState extends State<_TopSnackbarWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<Offset> _slideAnimation;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();

    _animationController = AnimationController(
      duration: const Duration(milliseconds: 500),
      vsync: this,
    );

    _slideAnimation =
        Tween<Offset>(
          begin: const Offset(0, -1),
          end: Offset.zero,
        ).animate(
          CurvedAnimation(
            parent: _animationController,
            curve: Curves.easeOutCubic,
          ),
        );

    _fadeAnimation =
        Tween<double>(
          begin: 0,
          end: 1,
        ).animate(
          CurvedAnimation(
            parent: _animationController,
            curve: Curves.easeInOutQuad,
          ),
        );
  }

  @override
  Future<void> didChangeDependencies() async {
    super.didChangeDependencies();
    await _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Positioned(
      top: 30.h,
      left: 16.w,
      right: 16.w,
      child: SlideTransition(
        position: _slideAnimation,
        child: FadeTransition(
          opacity: _fadeAnimation,
          child: Material(
            // ← Yeh yellow underline fix karega
            type: MaterialType.transparency,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(16.r),
              child: BackdropFilter(
                filter: ImageFilter.blur(
                  sigmaX: 5,
                  sigmaY: 5,
                ), // Better blur shade
                child: Container(
                  decoration: BoxDecoration(
                    color: widget.backgroundColor.withValues(
                      alpha: 0.85,
                    ), // Improved transparency
                    borderRadius: BorderRadius.circular(16.r),
                    border: Border.all(
                      color: theme.colorScheme.onSurface.withValues(
                        alpha: 0.12,
                      ),
                      width: 0.9,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: theme.shadowColor.withValues(alpha: 0.2),
                        blurRadius: 20,
                        offset: const Offset(0, 6),
                      ),
                    ],
                  ),
                  child: Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: 16.w,
                      vertical: 14.h,
                    ),
                    child: Row(
                      children: [
                        if (widget.icon != null) ...[
                          Icon(
                            widget.icon,
                            color: widget.iconColor ?? widget.textColor,
                            size: 24.sp,
                          ),
                          SizedBox(width: 14.w),
                        ],
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              if (widget.title != null &&
                                  widget.title!.isNotEmpty) ...[
                                Text(
                                  widget.title!,
                                  style: TextStyle(
                                    color: widget.textColor,
                                    fontSize: 14.sp,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                SizedBox(height: 3.h),
                              ],
                              Text(
                                widget.message,
                                style: TextStyle(
                                  color: widget.textColor.withValues(
                                    alpha: 0.95,
                                  ),
                                  fontSize: 12.sp,
                                  fontWeight: FontWeight.w500,
                                ),
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
