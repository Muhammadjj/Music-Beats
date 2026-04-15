import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lucide_icons/lucide_icons.dart';

/// Generic listy screen that can display any list of items [T]
/// [T] is the model type (e.g., HomeMusicTrackModel, SongResponse, etc.)
///
/// Usage:
/// ```dart
/// GenericListScreen<HomeMusicTrackModel>(
///   title: 'Album Songs',
///   items: songs,
///   isLoading: isLoading,
///   error: errorMessage,
///   onRetry: () => ref.refresh(notifierProvider),
///   itemBuilder: (context, item) => CustomTrackTile(track: item),
///   onItemTap: (item) => handlePlaySong(item),
/// )
/// ```
class GenericListScreen<T> extends StatelessWidget {
  const GenericListScreen({
    required this.title,
    required this.items,
    required this.itemBuilder,
    this.onItemTap,
    this.isLoading = false,
    this.error,
    this.onRetry,
    this.emptyMessage = 'No items available',
    super.key,
  });

  /// Screen title
  final String title;

  /// List of items to display
  final List<T> items;

  /// Builder function to create widgets for each item
  /// Use this to customize how each item is displayed
  final Widget Function(BuildContext context, T item) itemBuilder;

  /// Callback when an item is tapped
  final void Function(T item)? onItemTap;

  /// Loading state
  final bool isLoading;

  /// Error message to display
  final String? error;

  /// Callback to retry on error
  final VoidCallback? onRetry;

  /// Message to show when list is empty
  final String emptyMessage;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(title),
        leading: IconButton(
          icon: const Icon(LucideIcons.arrowLeft),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: _buildBody(),
    );
  }

  Widget _buildBody() {
    if (isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (error != null) {
      return _buildErrorWidget(error!);
    }

    if (items.isEmpty) {
      return Center(
        child: Text(emptyMessage),
      );
    }

    return ListView.builder(
      padding: EdgeInsets.all(16.w),
      itemCount: items.length,
      itemBuilder: (context, index) {
        final item = items[index];
        return GestureDetector(
          onTap: () => onItemTap?.call(item),
          child: itemBuilder(context, item),
        );
      },
    );
  }

  Widget _buildErrorWidget(String errorMessage) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(LucideIcons.alertCircle, size: 48.sp, color: Colors.red),
          SizedBox(height: 16.h),
          const Text('Error'),
          SizedBox(height: 8.h),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 24.w),
            child: Text(
              errorMessage,
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 12.sp, color: Colors.grey),
            ),
          ),
          SizedBox(height: 24.h),
          if (onRetry != null)
            ElevatedButton.icon(
              icon: Icon(LucideIcons.refreshCw),
              label: const Text('Retry'),
              onPressed: onRetry,
            ),
        ],
      ),
    );
  }
}
