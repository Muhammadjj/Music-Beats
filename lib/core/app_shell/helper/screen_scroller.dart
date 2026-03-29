
part of '../export.dart';

class ScreenWithScrollController extends StatefulWidget {
  const ScreenWithScrollController({
    required this.child,
    required this.scrollController,
    super.key,
  });

  final Widget child;
  final ScrollController scrollController;

  @override
  State<ScreenWithScrollController> createState() =>
      _ScreenWithScrollControllerState();
}

class _ScreenWithScrollControllerState
    extends State<ScreenWithScrollController> {
  @override
  Widget build(BuildContext context) {
    return ScrollControllerProvider(
      scrollController: widget.scrollController,
      child: widget.child,
    );
  }
}

class ScrollControllerProvider extends InheritedWidget {
  const ScrollControllerProvider({
    required this.scrollController,
    required super.child,
    super.key,
  });

  final ScrollController scrollController;

  static ScrollController? of(BuildContext context) {
    final provider = context
        .dependOnInheritedWidgetOfExactType<ScrollControllerProvider>();
    return provider?.scrollController;
  }

  @override
  bool updateShouldNotify(ScrollControllerProvider oldWidget) {
    return scrollController != oldWidget.scrollController;
  }
}
