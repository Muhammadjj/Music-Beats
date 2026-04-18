part of 'common.dart';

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

  final String title;
  final List<T> items;
  final Widget Function(BuildContext context, T item) itemBuilder;
  final void Function(T item)? onItemTap;
  final bool isLoading;
  final String? error;
  final VoidCallback? onRetry;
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
      return const CenterMusicLoading(size: 50);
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
              icon: const Icon(LucideIcons.refreshCw),
              label: const Text('Retry'),
              onPressed: onRetry,
            ),
        ],
      ),
    );
  }
}
