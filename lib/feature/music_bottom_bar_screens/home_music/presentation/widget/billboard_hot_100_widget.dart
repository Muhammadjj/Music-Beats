part of 'widget.dart';

//! ==================== BILLBOARD HOT 100 WIDGET ====================
class BillboardHot100Widget extends ConsumerStatefulWidget {
  const BillboardHot100Widget({
    required this.onBillboardTap,
    required this.onShowAllTap,
    super.key,
  });

  final void Function(int, List<BillboardChartItem>) onBillboardTap;
  final VoidCallback onShowAllTap;

  @override
  ConsumerState<BillboardHot100Widget> createState() =>
      _BillboardHot100WidgetState();
}

class _BillboardHot100WidgetState extends ConsumerState<BillboardHot100Widget> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref
          .read(billboardHot100Provider.notifier)
          .fetchSongs('billboard_hot_100');
    });
  }

  @override
  Widget build(BuildContext context) {
    final billboardAsync = ref.watch(billboardHot100Provider);

    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        final isCompact = width < 360;
        final cardWidth = isCompact
            ? 132.w
            : (width * 0.37).clamp(140.0, 172.0);
        final cardHeight = isCompact ? 176.h : 188.h;
        final imageHeight = isCompact ? 96.h : 104.h;
        final horizontalPadding = isCompact ? 12.w : 16.w;
        final itemSpacing = isCompact ? 10.w : 12.w;

        return billboardAsync.when(
          data: (chartItems) {
            if (chartItems.isEmpty) {
              return const SizedBox.shrink();
            }

            return SizedBox(
              height: cardHeight,
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: chartItems.length,
                  itemBuilder: (context, index) {
                    final item = chartItems[index];
                    return Padding(
                      padding: EdgeInsets.only(right: itemSpacing),
                      child: GestureDetector(
                        onTap: () => widget.onBillboardTap(index, chartItems),
                        child: _BillboardCard(
                          item: item,
                          cardWidth: cardWidth,
                          cardHeight: cardHeight,
                          imageHeight: imageHeight,
                          compact: isCompact,
                        ),
                      ),
                    );
                  },
                ),
              ),
            );
          },
          loading: () {
            return Padding(
              padding: EdgeInsets.all(isCompact ? 12.w : 16.w),
              child: const CenterMusicLoading(size: 40),
            );
          },
          error: (error, stackTrace) {
            return _buildErrorWidget(
              context,
              error: error.toString(),
              onRetry: () {
                ref.invalidate(billboardHot100Provider);
              },
            );
          },
        );
      },
    );
  }

  Widget _buildErrorWidget(
    BuildContext context, {
    required String error,
    required void Function() onRetry,
  }) {
    return Padding(
      padding: EdgeInsets.all(24.w),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            LucideIcons.alertCircle,
            size: 48.sp,
            color: Theme.of(context).colorScheme.error,
          ),
          SizedBox(height: 16.h),
          Text(
            'Error',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          SizedBox(height: 8.h),
          Text(
            error,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 12.sp,
              color: Theme.of(context).textTheme.bodyMedium?.color,
            ),
          ),
          SizedBox(height: 24.h),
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

//! ==================== BILLBOARD CARD ====================
class _BillboardCard extends StatelessWidget {
  const _BillboardCard({
    required this.item,
    required this.cardWidth,
    required this.cardHeight,
    required this.imageHeight,
    required this.compact,
  });

  final BillboardChartItem item;
  final double cardWidth;
  final double cardHeight;
  final double imageHeight;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      width: cardWidth,
      height: cardHeight,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12.r),
        color: theme.cardColor,
        border: Border.all(
          color: theme.dividerColor.withValues(alpha: 0.1),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: theme.shadowColor.withValues(alpha: 0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(12.r),
              topRight: Radius.circular(12.r),
            ),
            child: Stack(
              children: [
                Image.network(
                  item.imageUrl,
                  width: double.infinity,
                  height: imageHeight,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      width: double.infinity,
                      height: imageHeight,
                      color: Colors.grey[400],
                      child: const Icon(LucideIcons.music),
                    );
                  },
                ),
                Positioned(
                  top: 8.w,
                  right: 8.w,
                  child: Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 8.w,
                      vertical: 4.h,
                    ),
                    decoration: BoxDecoration(
                      color: theme.colorScheme.primary.withValues(alpha: 0.9),
                      borderRadius: BorderRadius.circular(6.r),
                    ),
                    child: Text(
                      '#${item.rank}',
                      style: TextStyle(
                        color: theme.colorScheme.onPrimary,
                        fontWeight: FontWeight.bold,
                        fontSize: compact ? 9.sp : 10.sp,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: Padding(
              padding: EdgeInsets.all(8.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item.title,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: compact ? 10.sp : 11.sp,
                          fontWeight: FontWeight.w600,
                          color: theme.textTheme.bodyLarge?.color,
                        ),
                      ),
                      SizedBox(height: 2.h),
                      Text(
                        item.artist,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: compact ? 8.sp : 9.sp,
                          color: theme.textTheme.bodyMedium?.color?.withValues(
                            alpha: 0.6,
                          ),
                        ),
                      ),
                    ],
                  ),
                  Text(
                    _getStatusLabel(item.status),
                    style: TextStyle(
                      fontSize: compact ? 9.sp : 10.sp,
                      color: theme.textTheme.bodySmall?.color,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  String _getStatusLabel(String status) {
    switch (status.toUpperCase()) {
      case 'UP':
        return '📈 Rising';
      case 'DOWN':
        return '📉 Falling';
      case 'NEW':
        return '🆕 New';
      case 'REENTRY':
        return '🔄 Re-Entry';
      default:
        return '→ Stable';
    }
  }
}
