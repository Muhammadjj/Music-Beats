// ignore_for_file: unused_element

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:music_beats/core/theme/export.dart';
import 'package:music_beats/export/export.dart';
import 'package:music_beats/feature/skelton/providers/global_playlist_provider.dart';

class SettingMusicBeatsScreen extends ConsumerStatefulWidget {
  const SettingMusicBeatsScreen({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _SettingMusicBeatsScreenState();
}

class _SettingMusicBeatsScreenState
    extends ConsumerState<SettingMusicBeatsScreen> {
  late ScrollController _scrollController;

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController();
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Watch theme provider for real-time updates
    final themeManager = ref.read(themeProvider.notifier);
    final currentThemeMode = themeManager.currentMode;

    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Theme.of(context).scaffoldBackgroundColor,
              Theme.of(context).scaffoldBackgroundColor.withValues(alpha: 0.8),
            ],
          ),
        ),
        child: SafeArea(
          child: CustomScrollView(
            // controller: _scrollController,
            slivers: [
              //! REUSABLE SLIVER APP BAR
              CustomSliverExpandableScreenAppBar(
                title: 'Settings',
                onBackPressed: () => context.pop(),
              ),
              // Content
              SliverPadding(
                padding: EdgeInsets.all(16.w),
                sliver: SliverList(
                  delegate: SliverChildListDelegate([
                    // Theme Settings Section
                    _buildSectionHeader(
                      'Appearance',
                    ),
                    SizedBox(height: 12.h),

                    // Theme Mode
                    _buildThemeModeCard(themeManager, currentThemeMode),
                    SizedBox(height: 16.h),

                    // Dark Mode Toggle
                    _buildDarkModeToggle(themeManager),
                    SizedBox(height: 24.h),

                    // Color Customization
                    _buildSectionHeader('Predefine Theme'),
                    SizedBox(height: 12.h),
                    _buildColorCustomizationSection(),
                    Consumer(
                      builder: (context, myType, child) {
                        final globalPlaylistSpace = ref.watch(
                          globalPlaylistProvider,
                        );
                        return SizedBox(
                          height: globalPlaylistSpace.isNotEmpty ? 80.h : 0,
                        );
                      },
                    ),
                  ]),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// Section Header Widget
  Widget _buildSectionHeader(
    String title,
  ) {
    return Text(
      title.toUpperCase(),
      style: AppTypography.bold14(
        color: Theme.of(context).textTheme.bodyMedium?.color,
      ).copyWith(letterSpacing: 0.8),
    );
  }

  /// Theme Mode Selection Card
  Widget _buildThemeModeCard(
    SimpleThemeManager themeManager,
    AppThemeMode currentMode,
  ) {
    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor.withValues(alpha: 0.5),
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(
          color: Theme.of(context).primaryColor.withValues(alpha: 0.3),
        ),
      ),
      padding: EdgeInsets.all(16.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 40.w,
                height: 40.w,
                decoration: BoxDecoration(
                  color: Theme.of(context).primaryColor.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(10.r),
                ),
                child: Icon(
                  LucideIcons.sun,
                  color: Theme.of(context).primaryColor,
                  size: 20.sp,
                ),
              ),
              SizedBox(width: 12.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Theme Mode',
                      style: AppTypography.bold14(
                        color: Theme.of(context).textTheme.bodyMedium?.color,
                      ),
                    ),
                    SizedBox(height: 4.h),
                    Text(
                      'Choose your preferred theme',
                      style: AppTypography.medium12(
                        color: Theme.of(context).textTheme.bodyMedium?.color,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: 16.h),
          // Theme Mode Options
          Row(
            children: [
              _buildThemeModeOption(
                icon: LucideIcons.sun,
                label: 'Light',
                isSelected: currentMode == AppThemeMode.light,
                onTap: () {
                  themeManager.setThemeMode(AppThemeMode.light);
                  setState(() {});
                },
              ),
              SizedBox(width: 12.w),
              _buildThemeModeOption(
                icon: LucideIcons.moon,
                label: 'Dark',
                isSelected: currentMode == AppThemeMode.dark,
                onTap: () {
                  themeManager.setThemeMode(AppThemeMode.dark);
                  setState(() {});
                },
              ),
              SizedBox(width: 12.w),
              _buildThemeModeOption(
                icon: LucideIcons.circle,
                label: 'System',
                isSelected: currentMode == AppThemeMode.system,
                onTap: () {
                  themeManager.setThemeMode(AppThemeMode.system);
                  setState(() {});
                },
              ),
            ],
          ),
        ],
      ),
    );
  }

  /// Theme Mode Option Button
  Widget _buildThemeModeOption({
    required IconData icon,
    required String label,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          decoration: BoxDecoration(
            color: isSelected
                ? Theme.of(context).primaryColor.withValues(alpha: 0.2)
                : Theme.of(context).cardColor.withValues(alpha: 0.3),
            borderRadius: BorderRadius.circular(10.r),
            border: Border.all(
              color: isSelected
                  ? Theme.of(context).primaryColor.withValues(alpha: 0.5)
                  : Theme.of(
                      context,
                    ).colorScheme.outline.withValues(alpha: 0.2),
              width: 1.5,
            ),
          ),
          padding: EdgeInsets.symmetric(vertical: 12.h),
          child: Column(
            children: [
              Icon(
                icon,
                color: isSelected
                    ? Theme.of(context).primaryColor
                    : Theme.of(context).textTheme.bodyMedium?.color,
                size: 24.sp,
              ),
              SizedBox(height: 4.h),
              Text(
                label,
                style: AppTypography.medium12(
                  color: isSelected
                      ? Theme.of(context).primaryColor
                      : Theme.of(context).textTheme.bodyMedium?.color,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// Dark Mode Toggle
  Widget _buildDarkModeToggle(SimpleThemeManager themeManager) {
    final isDark = themeManager.isDarkMode;

    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor.withValues(alpha: 0.5),
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(
          color: Theme.of(context).colorScheme.outline.withValues(alpha: 0.3),
        ),
      ),
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Container(
                width: 40.w,
                height: 40.w,
                decoration: BoxDecoration(
                  color: Theme.of(context).primaryColor.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(10.r),
                ),
                child: Icon(
                  LucideIcons.moon,
                  color: Theme.of(context).primaryColor,
                  size: 20.sp,
                ),
              ),
              SizedBox(width: 12.w),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Dark Mode',
                    style: AppTypography.bold14(
                      color: Theme.of(context).textTheme.bodyMedium?.color,
                    ),
                  ),
                  SizedBox(height: 4.h),
                  Text(
                    'Eye-friendly dark theme',
                    style: AppTypography.medium12(
                      color: Theme.of(context).textTheme.bodyMedium?.color,
                    ),
                  ),
                ],
              ),
            ],
          ),
          // Toggle Switch
          Container(
            decoration: BoxDecoration(
              color: Theme.of(
                context,
              ).colorScheme.outline.withValues(alpha: 0.3),
              borderRadius: BorderRadius.circular(20.r),
            ),
            padding: EdgeInsets.all(3.w),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                GestureDetector(
                  onTap: () {
                    if (!isDark) {
                      themeManager.toggleTheme();
                      setState(() {});
                    }
                  },
                  child: Container(
                    width: 28.w,
                    height: 28.w,
                    decoration: BoxDecoration(
                      color: isDark
                          ? Theme.of(context).primaryColor
                          : Colors.transparent,
                      borderRadius: BorderRadius.circular(16.r),
                    ),
                    child: Icon(
                      LucideIcons.check,
                      color: isDark
                          ? Theme.of(context).primaryColor
                          : Colors.transparent,
                      size: 14.sp,
                    ),
                  ),
                ),
                SizedBox(width: 4.w),
                GestureDetector(
                  onTap: () {
                    if (isDark) {
                      themeManager.toggleTheme();
                      setState(() {});
                    }
                  },
                  child: Container(
                    width: 28.w,
                    height: 28.w,
                    decoration: BoxDecoration(
                      color: !isDark
                          ? Theme.of(context).primaryColor
                          : Colors.transparent,
                      borderRadius: BorderRadius.circular(16.r),
                    ),
                    child: Icon(
                      LucideIcons.x,
                      color: !isDark
                          ? Theme.of(context).primaryColor
                          : Theme.of(context).textTheme.bodyMedium?.color,
                      size: 14.sp,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  /// Color Customization Section
  Widget _buildColorCustomizationSection() {
    final themeManager = ref.read(themeProvider.notifier);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Prebuilt Palettes Section
        Text(
          'Theme Palettes',
          style: AppTypography.bold14(
            color: Theme.of(context).textTheme.bodyMedium?.color,
          ),
        ),
        SizedBox(height: 12.h),
        _buildPaletteGrid(themeManager),
        SizedBox(height: 24.h),

        // Custom Color Picker Section
        // Text(
        //   'Custom Colors',
        //   style: AppTypography.bold14(
        //     color: Theme.of(context).textTheme.bodyMedium?.color,
        //   ),
        // ),
        // SizedBox(height: 12.h),

        // // Primary Color
        // _buildColorCard(
        //   title: 'Primary Color',
        //   subtitle: 'Main app color',
        //   icon: LucideIcons.palette,
        //   color: AppColors.kPrimaryColor,
        //   onTap: () => _showColorPickerDialog('Primary Color', (color) {
        //     themeManager.useDynamicColors(primary: color);
        //     setState(() {});
        //   }),
        // ),
        // SizedBox(height: 12.h),

        // // Secondary Color
        // _buildColorCard(
        //   title: 'Secondary Color',
        //   subtitle: 'Accent color',
        //   icon: LucideIcons.droplets,
        //   color: AppColors.secondary,
        //   onTap: () => _showColorPickerDialog('Secondary Color', (color) {
        //     themeManager.useDynamicColors(secondary: color);
        //     setState(() {});
        //   }),
        // ),
        // SizedBox(height: 12.h),

        // // Accent Color
        // _buildColorCard(
        //   title: 'Accent Color',
        //   subtitle: 'Highlight color',
        //   icon: LucideIcons.sparkles,
        //   color: AppColors.rain,
        //   onTap: () => _showColorPickerDialog('Accent Color', (color) {
        //     themeManager.useDynamicColors(accent: color);
        //     setState(() {});
        //   }),
        // ),
        // SizedBox(height: 16.h),

        // Reset Button
        _buildResetButton(),
      ],
    );
  }

  /// Palette Grid Widget
  Widget _buildPaletteGrid(SimpleThemeManager themeManager) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: 2.5,
      ),
      itemCount: themeManager.availablePalettes.length,
      itemBuilder: (context, index) {
        final paletteName = themeManager.availablePalettes[index];
        final isSelected = themeManager.currentPalette == paletteName;

        return _buildPaletteCard(
          name: paletteName,
          isSelected: isSelected,
          onTap: () {
            themeManager.applyPalette(paletteName);
            setState(() {});

            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text('Applied $paletteName theme'),
                backgroundColor: AppColors.kPrimaryColor,
                behavior: SnackBarBehavior.floating,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8.r),
                ),
              ),
            );
          },
        );
      },
    );
  }

  /// Palette Card Widget
  Widget _buildPaletteCard({
    required String name,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: isSelected
              ? AppColors.kPrimaryColor.withValues(alpha: 0.2)
              : AppColors.nightBorderPrimary.withValues(alpha: 0.3),
          borderRadius: BorderRadius.circular(10.r),
          border: Border.all(
            color: isSelected
                ? AppColors.kPrimaryColor
                : AppColors.nightBorderPrimary.withValues(alpha: 0.2),
            width: 2,
          ),
        ),
        padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
        child: Row(
          children: [
            // Palette indicator circle
            Container(
              width: 16.w,
              height: 16.w,
              decoration: BoxDecoration(
                color: AppColors.kPrimaryColor,
                borderRadius: BorderRadius.circular(8.r),
                border: Border.all(
                  color: AppColors.white,
                  width: 2,
                ),
              ),
            ),
            SizedBox(width: 8.w),
            // Palette name
            Expanded(
              child: Text(
                name,
                style: AppTypography.medium12(
                  color: isSelected
                      ? AppColors.kPrimaryColor
                      : Theme.of(context).textTheme.bodyMedium?.color,
                ),
                overflow: TextOverflow.ellipsis,
              ),
            ),
            // Checkmark if selected
            if (isSelected)
              Icon(
                LucideIcons.check,
                color: AppColors.kPrimaryColor,
                size: 16.sp,
              ),
          ],
        ),
      ),
    );
  }

  /// Color Card Widget
  Widget _buildColorCard({
    required String title,
    required String subtitle,
    required IconData icon,
    required Color color,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.nightBorderPrimary.withValues(alpha: 0.5),
          borderRadius: BorderRadius.circular(12.r),
          border: Border.all(
            color: AppColors.nightBorderPrimary.withValues(alpha: 0.3),
          ),
        ),
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                Container(
                  width: 40.w,
                  height: 40.w,
                  decoration: BoxDecoration(
                    color: color,
                    borderRadius: BorderRadius.circular(10.r),
                    border: Border.all(
                      color: AppColors.nightBorderPrimary.withValues(
                        alpha: 0.5,
                      ),
                      width: 1.5,
                    ),
                  ),
                  child: Icon(
                    icon,
                    color: Theme.of(context).textTheme.bodyMedium?.color,
                    size: 18.sp,
                  ),
                ),
                SizedBox(width: 12.w),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: AppTypography.bold14(
                        color: Theme.of(context).textTheme.bodyMedium?.color,
                      ),
                    ),
                    SizedBox(height: 4.h),
                    Text(
                      subtitle,
                      style: AppTypography.medium12(
                        color: Theme.of(
                          context,
                        ).textTheme.bodyMedium?.color?.withValues(alpha: 0.6),
                      ),
                    ),
                  ],
                ),
              ],
            ),
            Icon(
              LucideIcons.chevronRight,
              color: AppColors.secondary.withValues(alpha: 0.5),
              size: 18.sp,
            ),
          ],
        ),
      ),
    );
  }

  /// Reset Button
  Widget _buildResetButton() {
    final themeManager = ref.read(themeProvider.notifier);

    return GestureDetector(
      onTap: () {
        themeManager.resetToDefault();
        setState(() {});

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: const Text('Theme reset to default'),
            backgroundColor: AppColors.kPrimaryColor,
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8.r),
            ),
          ),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.kPrimaryColor.withValues(alpha: 0.2),
          borderRadius: BorderRadius.circular(12.r),
          border: Border.all(
            color: AppColors.kPrimaryColor.withValues(alpha: 0.5),
          ),
        ),
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              LucideIcons.undo2,
              color: AppColors.kPrimaryColor,
              size: 18.sp,
            ),
            SizedBox(width: 8.w),
            Text(
              'Reset to Default',
              style: AppTypography.bold14(color: AppColors.kPrimaryColor),
            ),
          ],
        ),
      ),
    );
  }

  /// Color Picker Dialog
  void _showColorPickerDialog(
    String colorType,
    void Function(Color) onColorSelected,
  ) {
    Color initialColor;

    // Get initial color based on colorType
    if (colorType == 'Primary Color') {
      initialColor = AppColors.kPrimaryColor;
    } else if (colorType == 'Secondary Color') {
      initialColor = AppColors.secondary;
    } else {
      initialColor = AppColors.rain;
    }

    showDialog<void>(
      context: context,
      builder: (context) => ThemePickerDialog(
        initialColor: initialColor,
        onColorSelected: (color) {
          onColorSelected(color);
          Navigator.pop(context);
        },
        selectedColorPickerName: colorType,
      ),
    );
  }
}
