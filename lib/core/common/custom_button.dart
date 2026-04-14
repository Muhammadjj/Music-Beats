//! Main mostly complete app uses button.
part of 'common.dart';

class CustomButton extends ConsumerWidget {
  const CustomButton({
    required this.onPressed,
    this.name,
    super.key,
    this.height,
    this.width,
    this.backgroundColor,
    this.textColor,
    this.fontSize,
    this.allPadding,
    this.padding,
    this.borderRadius,
    this.fontWeight,
    this.style,
    this.widget,
    this.borderColor,
  });

  final double? height;
  final double? width;
  final Color? backgroundColor;
  final Color? textColor;
  final VoidCallback? onPressed;
  final String? name;
  final double? fontSize;
  final double? allPadding;
  final double? borderRadius;
  final EdgeInsetsGeometry? padding;
  final FontWeight? fontWeight;
  final ButtonStyle? style;
  final Widget? widget;
  final Color? borderColor;
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeState = ref.watch(themeProvider);
    return SizedBox(
      width: width ?? double.infinity,
      height: height,
      child: ElevatedButton(
        onPressed: onPressed,
        style:
            style ??
            ElevatedButton.styleFrom(
              shadowColor: Colors.transparent,
              disabledBackgroundColor:
                  backgroundColor ??
                  themeState.colorScheme.onSurface.withAlpha(100),
              backgroundColor:
                  backgroundColor ?? themeState.colorScheme.primary,
              shape: RoundedRectangleBorder(
                side: BorderSide(
                  color: borderColor ?? themeState.colorScheme.primary,
                ),
                borderRadius: BorderRadius.circular(
                  borderRadius ?? 8,
                ), // Using default 8px radius
              ),
              // padding: padding ?? EdgeInsets.all(allPadding ?? 13),
              elevation: 0,
            ),
        child:
            widget ??
            AutoSizeText(
              name ?? 'Empty Button',
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                color: textColor,
                fontWeight: fontWeight ?? FontWeight.w600, // Semibold
                fontSize: fontSize ?? 16,
              ),
              //  TextStyle(
              //   color:
              //       textColor ??
              //       (darkMode ? AppColors.kWhite : Theme.of(context).cardColor),
              //   fontWeight: fontWeight ?? FontWeight.w600, // Semibold
              //   fontSize: fontSize ?? 16,
              // ),
            ),
      ),
    );
  }
}
