// ignore_for_file: must_be_immutable

part of 'common.dart';

class CustomAppBar extends StatefulWidget implements PreferredSizeWidget {
  CustomAppBar({
    required this.title,
    required this.size,
    this.titleWidget,
    this.titleStyle,
    this.centerTitle = true,
    this.actions,
    this.backgroundColor,
    this.elevation,
    this.scrolledUnderElevation,
    this.automaticallyImplyLeading = true,
    this.leading,
    this.bottom,
    this.shape,
    this.systemOverlayStyle,
    this.shadowColor,
    this.scrollController,
    this.largeTitleStyle,
    this.isAppShell = false,

    super.key,
  });
  final String title;
  final TextStyle? titleStyle;
  final bool centerTitle;
  final List<Widget>? actions;
  final Color? backgroundColor;
  final double? elevation;
  final double? scrolledUnderElevation;
  final bool automaticallyImplyLeading;
  final Widget? leading;
  final PreferredSizeWidget? bottom;
  final ShapeBorder? shape;
  final SystemUiOverlayStyle? systemOverlayStyle;
  final Color? shadowColor;
  final Widget? titleWidget;
  final ScrollController? scrollController;
  final TextStyle? largeTitleStyle;
  final bool isAppShell;
  Size size;

  @override
  State<CustomAppBar> createState() => _CustomAppBarState();

  @override
  Size get preferredSize {
    final bottomHeight = bottom?.preferredSize.height ?? 0.0;
    return Size.fromHeight(120.0 + bottomHeight);
  }
}

class _CustomAppBarState extends State<CustomAppBar>
    with TickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _actionsAnimation;
  late Animation<double> _heightAnimation;
  late Animation<Alignment> _alignmentAnimation;
  late Animation<double> _fontSizeAnimation;

  bool _isScrolled = false;

  static const double _expandedHeight = 120;
  static const double _collapsedHeight = 100;
  static const double _scrollThreshold = 20;

  @override
  void initState() {
    super.initState();

    _animationController = AnimationController(
      duration: const Duration(milliseconds: 250),
      vsync: this,
    );

    _actionsAnimation = Tween<double>(begin: 1, end: 0.8).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: const Interval(0, 0.7, curve: Curves.easeInOutCubic),
      ),
    );

    _heightAnimation =
        Tween<double>(begin: _expandedHeight, end: _collapsedHeight).animate(
          CurvedAnimation(
            parent: _animationController,
            curve: Curves.easeInOutCubic,
          ),
        );

    _alignmentAnimation =
        Tween<Alignment>(
          begin: Alignment.bottomLeft,
          end: Alignment.center,
        ).animate(
          CurvedAnimation(
            parent: _animationController,
            curve: Curves.easeInOutCubic,
          ),
        );

    _fontSizeAnimation = Tween<double>(begin: 32, end: 18).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: Curves.easeInOutCubic,
      ),
    );

    // Listen to scroll controller if provided
    if (widget.scrollController != null) {
      widget.scrollController!.addListener(_scrollListener);
    }
  }

  void _scrollListener() {
    if (widget.scrollController != null) {
      final offset = widget.scrollController!.offset;

      final shouldCollapse = offset > _scrollThreshold;

      if (shouldCollapse != _isScrolled) {
        setState(() {
          _isScrolled = shouldCollapse;
        });

        if (_isScrolled) {
          _animationController.forward();
        } else {
          _animationController.reverse();
        }
      }
    }
  }

  @override
  void dispose() {
    _animationController.dispose();
    if (widget.scrollController != null) {
      widget.scrollController!.removeListener(_scrollListener);
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    widget.size = MediaQuery.of(context).size;
    final theme = Theme.of(context);

    return AnimatedBuilder(
      animation: _animationController,
      builder: (context, child) {
        return Container(
          height: _heightAnimation.value,
          decoration: BoxDecoration(
            color: widget.backgroundColor ?? theme.scaffoldBackgroundColor,
            boxShadow: _isScrolled
                ? [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      offset: const Offset(0, 2),
                      blurRadius: 4,
                    ),
                  ]
                : null,
          ),
          child: SafeArea(
            child: Stack(
              children: [
                // Back button / Leading
                if (widget.automaticallyImplyLeading &&
                    (widget.leading != null || Navigator.of(context).canPop()))
                  Positioned(
                    left: 6,
                    bottom: widget.titleStyle != null
                        ? 12
                        : !_isScrolled
                        ? 0
                        : 5,

                    child:
                        widget.leading ??
                        IconButton(
                          onPressed: () => Navigator.of(context).pop(),
                          icon: const Icon(Icons.arrow_back_ios),
                          color: theme.iconTheme.color,
                          // iconSize: _isScrolled
                          //     ? AppThemeConfig.iconSizeSmall
                          //     : AppThemeConfig.iconSizeMedium,
                        ),
                  ),

                // Actions with fade animation
                if (widget.actions != null && !widget.isAppShell)
                  Positioned(
                    right: 16,
                    top: _isScrolled
                        ? widget.isAppShell
                              ? 2
                              : 0
                        : 40,
                    bottom: _isScrolled
                        ? 0
                        : widget.isAppShell
                        ? 0
                        : 0,
                    child: FadeTransition(
                      opacity: _actionsAnimation,
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: widget.actions!,
                      ),
                    ),
                  ),
                // Large title (when expanded)
                Positioned.fill(
                  child: Align(
                    alignment: _alignmentAnimation.value,
                    child: Padding(
                      padding: EdgeInsets.only(
                        left: !_isScrolled
                            ? (widget.automaticallyImplyLeading &&
                                      Navigator.of(context).canPop()
                                  ? 50
                                  : 16)
                            : 16,
                        bottom: widget.titleStyle != null
                            ? 25
                            : !_isScrolled
                            ? 0
                            : 0,
                        right: !_isScrolled
                            ? (widget.actions != null ? 120 : 16)
                            : 16,
                      ),
                      child:
                          widget.titleWidget ??
                          Text(
                            widget.title,
                            style:
                                widget.titleStyle ??
                                (TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                )).copyWith(fontSize: _fontSizeAnimation.value),
                            textAlign: _isScrolled
                                ? TextAlign.center
                                : TextAlign.left,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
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

class CustomAppBarHelper {
  static Widget actionButton({
    required VoidCallback onPressed,
    required IconData icon,
    required ThemeData theme,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4),
      child:
          //  Container(
          //   width: 35,
          //   height: 35,
          //   decoration: BoxDecoration(
          //     color: theme.colorScheme.primary,
          //     borderRadius: BorderRadius.circular(8), // smooth corners
          //     boxShadow: [
          //       BoxShadow(
          //         color: Colors.black.withOpacity(0.1),
          //         offset: const Offset(0, 2),
          //         blurRadius: 4,
          //       ),
          //     ],
          //   ),
          // child:
          GestureDetector(
            onTap: onPressed,
            child: Icon(
              icon,
              // color: theme.colorScheme.onPrimary,
              size: 22,
            ),
          ),
      // ),
    );
  }
}
