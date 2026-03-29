part of 'common.dart';

/// ============================================================================
/// ! Custom Generic Text Field Widget - Reusable across the app
/// ============================================================================

class CustomTextField extends StatefulWidget {
  const CustomTextField({
    required this.controller,
    required this.label,
    required this.hint,
    required this.icon,
    this.keyboardType = TextInputType.text,
    this.validator,
    this.isPasswordField = false,
    this.visibilityNotifier,
    this.onChanged,
    this.onEditingComplete,
    this.textCapitalization = TextCapitalization.none,
    this.readOnly = false,
    this.onTap,
    this.minLines,
    this.maxLines = 1,
    this.maxLength,
    this.enabled = true,
    this.suffixIcon,
    super.key,
  });

  final TextEditingController controller;
  final String label;
  final String hint;
  final IconData icon;
  final TextInputType keyboardType;
  final String? Function(String?)? validator;
  final bool isPasswordField;
  final ValueNotifier<bool>? visibilityNotifier;
  final void Function(String)? onChanged;
  final VoidCallback? onEditingComplete;
  final TextCapitalization textCapitalization;
  final bool readOnly;
  final VoidCallback? onTap;
  final int? minLines;
  final int maxLines;
  final int? maxLength;
  final bool enabled;
  final Widget? suffixIcon;

  @override
  State<CustomTextField> createState() => _CustomTextFieldState();
}

class _CustomTextFieldState extends State<CustomTextField> {
  late ValueNotifier<bool> _internalVisibilityNotifier;

  @override
  void initState() {
    super.initState();
    // Use provided notifier or create internal one
    _internalVisibilityNotifier =
        widget.visibilityNotifier ?? ValueNotifier(false);
  }

  @override
  void dispose() {
    // Only dispose if we created it internally
    if (widget.visibilityNotifier == null) {
      _internalVisibilityNotifier.dispose();
    }
    super.dispose();
  }

  InputDecoration _buildInputDecoration(bool isVisible) {
    return InputDecoration(
      hintText: widget.hint,
      hintStyle: AppTypography.medium14(
        color: AppColors.secondary.withOpacity(0.7),
      ),
      prefixIcon: Icon(
        widget.icon,
        color: AppColors.kPrimaryColor,
        size: 20.sp,
      ),
      suffixIcon: widget.isPasswordField
          ? GestureDetector(
              onTap: () {
                _internalVisibilityNotifier.value =
                    !_internalVisibilityNotifier.value;
              },
              child: Icon(
                isVisible ? LucideIcons.eye : LucideIcons.eyeOff,
                color: AppColors.secondary,
                size: 20.sp,
              ),
            )
          : widget.suffixIcon,
      filled: true,
      fillColor: AppColors.nightBorderPrimary.withOpacity(0.5),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12.r),
        borderSide: BorderSide(
          color: AppColors.nightBorderPrimary.withOpacity(0.3),
        ),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12.r),
        borderSide: BorderSide(
          color: AppColors.nightBorderPrimary.withOpacity(0.3),
        ),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12.r),
        borderSide: const BorderSide(
          color: AppColors.kPrimaryColor,
        ),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12.r),
        borderSide: BorderSide(
          color: AppColors.kErrorRedColors,
        ),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12.r),
        borderSide: BorderSide(
          color: AppColors.kErrorRedColors,
        ),
      ),
      contentPadding: EdgeInsets.symmetric(
        horizontal: 16.w,
        vertical: 14.h,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        //! Label
        Text(
          widget.label,
          style: AppTypography.medium14(color: AppColors.white),
        ),
        SizedBox(height: 8.h),
        //! Text Form Field
        ValueListenableBuilder<bool>(
          valueListenable: _internalVisibilityNotifier,
          builder: (context, isVisible, _) {
            return TextFormField(
              controller: widget.controller,
              keyboardType: widget.keyboardType,
              textCapitalization: widget.textCapitalization,
              obscureText: widget.isPasswordField && !isVisible,
              readOnly: widget.readOnly,
              enabled: widget.enabled,
              minLines: widget.minLines,
              maxLines: widget.isPasswordField ? 1 : widget.maxLines,
              maxLength: widget.maxLength,
              onChanged: widget.onChanged,
              onEditingComplete: widget.onEditingComplete,
              onTap: widget.onTap,
              validator: widget.validator,
              style: AppTypography.medium14(color: AppColors.white),
              decoration: _buildInputDecoration(isVisible),
            );
          },
        ),
      ],
    );
  }
}
