part of '../export.dart';

//! Custom Reusable Bottom Navigation Bar Widget
class CustomBottomNavBar extends ConsumerWidget {
  const CustomBottomNavBar({
    required this.items,
    required this.providerKey,
    super.key,
  });
  final List<Map<String, dynamic>> items;
  final String providerKey;
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    // Use read instead of watch for the initial value
    final selectedIndex = ref.read(bottomNavIndexProvider(providerKey));

    return Theme(
      data: theme.copyWith(
        splashColor: theme.scaffoldBackgroundColor,
        highlightColor: theme.scaffoldBackgroundColor,
      ),
      child: BottomNavigationBar(
        backgroundColor:
            theme.bottomNavigationBarTheme.backgroundColor ??
            theme.scaffoldBackgroundColor,
        unselectedItemColor:
            theme.bottomNavigationBarTheme.unselectedItemColor ??
            theme.unselectedWidgetColor,
        showUnselectedLabels: false,
        showSelectedLabels: true,
        selectedItemColor:
            theme.bottomNavigationBarTheme.selectedItemColor ??
            theme.primaryColor,
        type: BottomNavigationBarType.fixed,
        selectedLabelStyle:
            theme.bottomNavigationBarTheme.selectedLabelStyle ??
            GoogleFonts.raleway(
              fontSize: 12,
              fontWeight: FontWeight.w500,
            ),
        unselectedLabelStyle:
            theme.bottomNavigationBarTheme.unselectedLabelStyle ??
            GoogleFonts.raleway(fontSize: 12),
        currentIndex: selectedIndex,
        onTap: (index) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            ref.read(bottomNavIndexProvider(providerKey).notifier).state =
                index;
          });
        },
        mouseCursor: SystemMouseCursors.click,
        items: items
            .map(
              (e) => BottomNavigationBarItem(
                icon: Icon(
                  e['icon'] as IconData,
                  color:
                      theme.bottomNavigationBarTheme.unselectedItemColor ??
                      theme.unselectedWidgetColor,
                ),
                activeIcon: Icon(
                  e['icon'] as IconData,
                  color:
                      theme.bottomNavigationBarTheme.selectedItemColor ??
                      theme.primaryColor,
                ),
                label: e['label'] as String,
              ),
            )
            .toList(),
      ),
    );
  }
}

///! Simple model for bottom nav item
class BottomNavItemModel {
  BottomNavItemModel({
    required this.icon,
    required this.label,
  });
  final IconData icon;
  final String label;
}
