part of 'export.dart';

class AppShell extends ConsumerStatefulWidget {
  const AppShell({
    required this.navItems,
    required this.providerKey,
    required this.actions,
    this.userRole = 'user', // Add user role for dynamic settings
    
    super.key,
  });

  final String providerKey;
  final List<Map<String, dynamic>> navItems;
  final String userRole; // New: user role for settings customization
  final List<Widget>? actions;

  @override
  ConsumerState<AppShell> createState() => _AppShellState();
}

class _AppShellState extends ConsumerState<AppShell> {
  late final ScrollController _scrollController;
  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController();
    // Initialize screens based on navItems
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final selectedIndex = ref.watch(bottomNavIndexProvider(widget.providerKey));

    return Scaffold(
      appBar: CustomAppBar(
        isAppShell: true,
        scrollController: _scrollController,
        title: widget.navItems[selectedIndex]['label'] as String,
        size: size,
        centerTitle: false,
        automaticallyImplyLeading: false,

        actions: [
          ...widget.actions ?? [],
          CustomAppBarHelper.actionButton(
            onPressed: () {},
            icon: LucideIcons.bell,
            theme: Theme.of(context),
          ),
          Container(
            margin: const EdgeInsets.only(left: 8.0),
            padding: const EdgeInsets.all(4),
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.primaryContainer,
              borderRadius: BorderRadius.circular(8),
            ),
            child: GestureDetector(
              onTap: () {},
              child: Icon(
                LucideIcons.menu,
                color: Theme.of(context).colorScheme.onPrimaryContainer,
              ),
            ),
          ),
        ],
      ),
     
      body: ScreenWithScrollController(
        scrollController: _scrollController,
        child: widget.navItems[selectedIndex]['screen'] as Widget,
      ),
      bottomNavigationBar: CustomBottomNavBar(
        providerKey: widget.providerKey,
        items: widget.navItems,
      ),
    );
  }
}
