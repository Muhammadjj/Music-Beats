// ignore_for_file: must_be_immutable

part of 'common.dart';

/// Beautiful SliverAppBar for Music Beats
class CustomAppBar extends StatefulWidget {
  const CustomAppBar({
    required this.title,
    this.titleWidget,
    this.titleStyle,
    this.actions,
    this.backgroundColor,
    this.automaticallyImplyLeading = true,
    this.leading,
    this.scrollController,
    this.expandedHeight = 140,
    this.backgroundGradient,
    this.flexibleSpace,
    this.pinned = true,
    this.floating = true,
    this.snap = true,
    super.key,
  });

  final String title;
  final TextStyle? titleStyle;
  final List<Widget>? actions;
  final Color? backgroundColor;
  final bool automaticallyImplyLeading;
  final Widget? leading;
  final ScrollController? scrollController;
  final Widget? titleWidget;
  final double expandedHeight;
  final Gradient? backgroundGradient;
  final Widget? flexibleSpace;
  final bool pinned;
  final bool floating;
  final bool snap;

  @override
  State<CustomAppBar> createState() => _CustomAppBarState();
}

class _CustomAppBarState extends State<CustomAppBar> {
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return SliverAppBar(
      expandedHeight: widget.expandedHeight,
      floating: widget.floating,
      pinned: widget.pinned,
      snap: widget.snap,
      automaticallyImplyLeading: false,
      elevation: 0,
      scrolledUnderElevation: 0,
      backgroundColor: widget.backgroundColor ?? theme.scaffoldBackgroundColor,
      leading: widget.automaticallyImplyLeading
          ? (widget.leading ??
                (Navigator.of(context).canPop()
                    ? BackButton(color: theme.iconTheme.color)
                    : null))
          : null,
      actions: widget.actions,
      flexibleSpace: FlexibleSpaceBar(
        centerTitle: false,
        titlePadding: EdgeInsets.only(
          left: widget.automaticallyImplyLeading ? 56 : 16,
          right: widget.actions != null ? 70 : 16,
          bottom: 16,
        ),
        title:
            widget.titleWidget ??
            Text(
              widget.title,
              style:
                  widget.titleStyle ??
                  TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 0.5,
                    fontFamily: 'Gilroy',
                    color: theme.textTheme.headlineSmall?.color,
                  ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
        background:
            widget.flexibleSpace ??
            Container(
              decoration: BoxDecoration(
                gradient:
                    widget.backgroundGradient ??
                    LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        theme.scaffoldBackgroundColor,
                        theme.scaffoldBackgroundColor.withOpacity(0.85),
                      ],
                    ),
              ),
              child: Stack(
                children: [
                  // Decorative circle elements
                  Positioned(
                    top: -50,
                    right: -50,
                    child: Container(
                      width: 200,
                      height: 200,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: theme.colorScheme.primary.withOpacity(0.08),
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: -30,
                    left: -30,
                    child: Container(
                      width: 150,
                      height: 150,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: theme.colorScheme.secondary.withOpacity(0.06),
                      ),
                    ),
                  ),
                ],
              ),
            ),
      ),
    );
  }
}

class CustomAppBarHelper {
  static Widget actionButton({
    required VoidCallback onPressed,
    required IconData icon,
    required ThemeData theme,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: GestureDetector(
        onTap: onPressed,
        child: Icon(icon, size: 24),
      ),
    );
  }
}
