part of 'common.dart';

class MusicLoadingWidget extends StatelessWidget {
  const MusicLoadingWidget({
    super.key,
    this.size = 50.0,
    this.backgroundColor,
    this.customBuilder,
    this.animationType = 1,
  });
  final double size;

  final Color? backgroundColor;

  final Widget Function(BuildContext context)? customBuilder;

  final int animationType;

  @override
  Widget build(BuildContext context) {
    final loaderColor = Theme.of(context).primaryColor;
    final bgColor = backgroundColor ?? Colors.transparent;

    if (customBuilder != null) {
      return customBuilder!(context);
    }

    return ColoredBox(
      color: bgColor,
      child: Center(
        child: _buildAnimationByType(loaderColor),
      ),
    );
  }

  Widget _buildAnimationByType(Color color) {
    switch (animationType) {
      case 0:
        return LoadingAnimationWidget.staggeredDotsWave(
          color: color,
          size: size,
        );
      case 1:
        return LoadingAnimationWidget.stretchedDots(
          color: color,
          size: size,
        );
      // Pulse
      case 2:
        return LoadingAnimationWidget.threeArchedCircle(
          color: color,
          size: size,
        );
      // Beat (Music-themed)
      case 3:
        return LoadingAnimationWidget.hexagonDots(
          color: color,
          size: size,
        );
      // Default: Twinkle
      default:
        return LoadingAnimationWidget.stretchedDots(
          color: color,
          size: size,
        );
    }
  }
}

/// ! Full Screen Loading Dialog Overlay

class MusicLoadingOverlay extends StatelessWidget {
  const MusicLoadingOverlay({
    super.key,
    this.message = 'Loading...',
    this.size = 60.0,
    this.animationType = 1,
    this.backgroundColor,
  });
  final String? message;
  final double size;
  final int animationType;
  final Color? backgroundColor;

  @override
  Widget build(BuildContext context) {
    final loaderColor = Theme.of(context).primaryColor;
    final bgColor =
        backgroundColor ?? Theme.of(context).scaffoldBackgroundColor;

    return ColoredBox(
      color: bgColor.withValues(alpha: 0.9),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          MusicLoadingWidget(
            size: size,
            animationType: animationType,
          ),
          if (message != null && message!.isNotEmpty) ...[
            const SizedBox(height: 20),
            Text(
              message!,
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                color: loaderColor,
                fontWeight: FontWeight.w500,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ],
      ),
    );
  }
}

// ! Center Loading Widget - Minimal variant

class CenterMusicLoading extends StatelessWidget {
  const CenterMusicLoading({
    super.key,
    this.size = 40.0,
    this.animationType = 1,
  });
  final double size;
  final int animationType;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: MusicLoadingWidget(
        size: size,
        animationType: animationType,
      ),
    );
  }
}

// ! Shimmer Loading Card - For list items during loading

class MusicLoadingCard extends StatelessWidget {
  const MusicLoadingCard({
    super.key,
    this.height = 200,
    this.width = double.infinity,
    this.borderRadius = const BorderRadius.all(Radius.circular(12)),
  });
  final double height;
  final double width;
  final BorderRadius borderRadius;

  @override
  Widget build(BuildContext context) {
    final primaryColor = Theme.of(context).primaryColor;
    final cardColor = Theme.of(context).cardColor;

    return Container(
      height: height,
      width: width,
      decoration: BoxDecoration(
        borderRadius: borderRadius,
        color: cardColor,
        border: Border.all(
          color: primaryColor.withValues(alpha: 0.1),
        ),
      ),
      child: const Center(
        child: MusicLoadingWidget(
          size: 40,
        ),
      ),
    );
  }
}

// ! Helper Function - Show Loading Dialog
Future<void> showMusicLoadingDialog(
  BuildContext context, {
  String message = '',
  bool barrierDismissible = false,
}) {
  return showDialog(
    context: context,
    barrierDismissible: barrierDismissible,
    builder: (context) => PopScope(
      canPop: barrierDismissible,
      child: MusicLoadingOverlay(
        message: message,
      ),
    ),
  );
}

/// Helper to dismiss loading dialog
void dismissMusicLoadingDialog(BuildContext context) {
  if (Navigator.of(context, rootNavigator: true).canPop()) {
    Navigator.of(context, rootNavigator: true).pop();
  }
}
