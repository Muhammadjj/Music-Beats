// part of 'export.dart';

// class AppShell extends ConsumerStatefulWidget {
//   const AppShell({
//     required this.navItems,
//     required this.providerKey,
//     required this.actions,
//     this.userRole = 'user', // Add user role for dynamic settings

//     super.key,
//   });

//   final String providerKey;
//   final List<Map<String, dynamic>> navItems;
//   final String userRole; // New: user role for settings customization
//   final List<Widget>? actions;

//   @override
//   ConsumerState<AppShell> createState() => _AppShellState();
// }

// class _AppShellState extends ConsumerState<AppShell> {
//   late final ScrollController _scrollController;
//   @override
//   void initState() {
//     super.initState();
//     _scrollController = ScrollController();
//     // Initialize screens based on navItems
//   }

//   @override
//   void dispose() {
//     _scrollController.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     final selectedIndex = ref.watch(bottomNavIndexProvider(widget.providerKey));

//     return Scaffold(
//       body: CustomScrollView(
//         controller: _scrollController,
//         slivers: [
//           // CustomAppBar(
//           //   scrollController: _scrollController,
//           //   title: widget.navItems[selectedIndex]['label'] as String,
//           //   automaticallyImplyLeading: false,
//           //   actions: widget.actions ?? [],
//           // ),
//           SliverToBoxAdapter(
//             child: widget.navItems[selectedIndex]['screen'] as Widget,
//           ),
//         ],
//       ),
//       bottomNavigationBar: CustomBottomNavBar(
//         providerKey: widget.providerKey,
//         items: widget.navItems,
//       ),
//     );
//   }
// }
