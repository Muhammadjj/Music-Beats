part of 'common.dart';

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
                    fontFamily: 'Unageo',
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
                        theme.scaffoldBackgroundColor.withValues(alpha: 0.85),
                      ],
                    ),
              ),
              child: CustomAppBarHelper.buildDecorativeCircles(theme),
            ),
      ),
    );
  }
}

//! Helper class for CustomAppBar to keep the main widget clean and focused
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

  ///! Decorative Background Circles
  static Widget buildDecorativeCircles(ThemeData theme) {
    return Stack(
      children: [
        // Top-right decorative circle (Primary color)
        Positioned(
          top: -50,
          right: -50,
          child: Container(
            width: 200,
            height: 200,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: theme.colorScheme.primary.withValues(alpha: 0.08),
            ),
          ),
        ),
        // Bottom-left decorative circle (Secondary color)
        Positioned(
          bottom: -30,
          left: -30,
          child: Container(
            width: 150,
            height: 150,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: theme.colorScheme.secondary.withValues(alpha: 0.06),
            ),
          ),
        ),
      ],
    );
  }
}

//! Simple SliverAppBar with Screen
class CustomSliverExpandableScreenAppBar extends StatelessWidget {
  const CustomSliverExpandableScreenAppBar({
    required this.title,
    required this.onBackPressed,
    this.expandedHeight = 100,
    this.backgroundColor,
    this.titleStyle,
    this.leading,
    this.actions,
    this.pinned = true,
    this.scrolledUnderElevation = 0,
    this.leadingIcon = const Icon(LucideIcons.chevronLeft),
    super.key,
  });
  final String title;
  final VoidCallback onBackPressed;
  final double expandedHeight;
  final Color? backgroundColor;
  final TextStyle? titleStyle;
  final Widget? leading;
  final List<Widget>? actions;
  final bool pinned;
  final double scrolledUnderElevation;
  final Widget leadingIcon;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return SliverAppBar(
      pinned: pinned,
      elevation: 0,
      backgroundColor:
          backgroundColor ??
          theme.scaffoldBackgroundColor.withValues(
            alpha: 0.8,
          ),
      expandedHeight: expandedHeight,
      scrolledUnderElevation: scrolledUnderElevation,
      leading:
          leading ??
          IconButton(
            icon: leadingIcon,
            onPressed: onBackPressed,
          ),
      actions: actions,
      flexibleSpace: FlexibleSpaceBar(
        title: Text(
          title,
          style:
              titleStyle ??
              theme.textTheme.headlineSmall?.copyWith(
                color: theme.textTheme.bodyMedium?.color,
                fontSize: 20.sp,
                fontWeight: FontWeight.bold,
              ),
        ),
        centerTitle: true,
      ),
    );
  }
}
