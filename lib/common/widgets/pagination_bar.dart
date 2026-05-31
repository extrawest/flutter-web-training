import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_web_training/generated/generated.dart';

class PaginatedPageScaffold extends StatelessWidget {
  const PaginatedPageScaffold({
    super.key,
    this.appBar,
    required this.body,
  });

  final PreferredSizeWidget? appBar;
  final Widget body;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      primary: false,
      backgroundColor: Theme.of(context).colorScheme.surface,
      appBar: appBar,
      body: body,
    );
  }
}

class PaginatedScrollView extends StatelessWidget {
  const PaginatedScrollView({
    super.key,
    required this.slivers,
    this.pagination,
    this.physics = const AlwaysScrollableScrollPhysics(),
  });

  final List<Widget> slivers;
  final PaginationBar? pagination;
  final ScrollPhysics physics;

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      physics: physics,
      slivers: [
        ...slivers,
        if (pagination != null)
          SliverToBoxAdapter(
            child: _PaginationFooterContainer(child: pagination!),
          ),
      ],
    );
  }
}

class _PaginationFooterContainer extends StatelessWidget {
  const _PaginationFooterContainer({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return ColoredBox(
      color: colorScheme.surface,
      child: DecoratedBox(
        decoration: BoxDecoration(
          border: Border(
            top: BorderSide(color: colorScheme.outline.withValues(alpha: 0.35)),
          ),
        ),
        child: child,
      ),
    );
  }
}

class PaginationBar extends StatelessWidget {
  /// hide range label on mobile view
  static const _statusBreakpoint = 600.0;

  const PaginationBar({
    super.key,
    required this.currentPage,
    required this.totalItems,
    required this.pageSize,
    required this.itemsOnPage,
    required this.itemLabel,
    required this.onPageSelected,
  });

  /// Zero-based page index from the API.
  final int currentPage;
  final int totalItems;
  final int pageSize;
  final int itemsOnPage;
  final String itemLabel;
  final ValueChanged<int> onPageSelected;

  int get _totalPages =>
      pageSize > 0 ? (totalItems / pageSize).ceil().clamp(1, 999999) : 1;

  bool get _hasPrevious => currentPage > 0;

  bool get _hasNext => (currentPage + 1) * pageSize < totalItems;

  int get _rangeStart =>
      totalItems == 0 || itemsOnPage == 0 ? 0 : currentPage * pageSize + 1;

  int get _rangeEnd {
    if (totalItems == 0 || itemsOnPage == 0) {
      return 0;
    }
    final end = currentPage * pageSize + itemsOnPage;
    return end > totalItems ? totalItems : end;
  }

  @override
  Widget build(BuildContext context) {
    if (totalItems == 0) {
      return const SizedBox.shrink();
    }

    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final muted = colorScheme.onSurfaceVariant;
    final emphasis = colorScheme.onSurface;
    final pageEntries = _buildPageEntries();

    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 16),
        child: LayoutBuilder(
          builder: (context, constraints) {
            final stackVertically = constraints.maxWidth < 520;
            final showRangeStatus = constraints.maxWidth >= _statusBreakpoint;

            final status = _StatusText(
              rangeStart: _rangeStart,
              rangeEnd: _rangeEnd,
              totalItems: totalItems,
              itemLabel: itemLabel,
              muted: muted,
              emphasis: emphasis,
            );

            final controls = _PageControls(
              pageEntries: pageEntries,
              currentPage: currentPage,
              hasPrevious: _hasPrevious,
              hasNext: _hasNext,
              colorScheme: colorScheme,
              onPrevious: () => onPageSelected(currentPage - 1),
              onNext: () => onPageSelected(currentPage + 1),
              onPageSelected: onPageSelected,
            );

            if (stackVertically) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  if (showRangeStatus) ...[
                    status,
                    const SizedBox(height: 12),
                  ],
                  Center(child: controls),
                ],
              );
            }

            return Row(
              mainAxisAlignment: showRangeStatus
                  ? MainAxisAlignment.start
                  : MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                if (showRangeStatus) Expanded(child: status),
                controls,
              ],
            );
          },
        ),
      ),
    );
  }

  List<_PageEntry> _buildPageEntries() {
    final total = _totalPages;
    if (total <= 1) {
      return [_PageEntry.page(1)];
    }

    final current = currentPage + 1;
    final pageNumbers = <int>{
      1,
      total,
      current,
      current - 1,
      current + 1,
    }..removeWhere((p) => p < 1 || p > total);

    final sorted = pageNumbers.toList()..sort();
    final entries = <_PageEntry>[];

    for (var i = 0; i < sorted.length; i++) {
      if (i > 0 && sorted[i] - sorted[i - 1] > 1) {
        entries.add(const _PageEntry.ellipsis());
      }
      entries.add(_PageEntry.page(sorted[i]));
    }

    return entries;
  }
}

class _StatusText extends StatelessWidget {
  const _StatusText({
    required this.rangeStart,
    required this.rangeEnd,
    required this.totalItems,
    required this.itemLabel,
    required this.muted,
    required this.emphasis,
  });

  final int rangeStart;
  final int rangeEnd;
  final int totalItems;
  final String itemLabel;
  final Color muted;
  final Color emphasis;

  @override
  Widget build(BuildContext context) {
    final style = Theme.of(context).textTheme.bodyMedium;
    final mutedStyle = style?.copyWith(color: muted);
    final boldStyle = style?.copyWith(
      color: emphasis,
      fontWeight: FontWeight.w600,
    );

    return Text.rich(
      TextSpan(
        style: mutedStyle,
        children: [
          TextSpan(text: LocaleKeys.pagination_showed.tr()),
          TextSpan(text: ' '),
          TextSpan(text: '$rangeStart–$rangeEnd', style: boldStyle),
          TextSpan(text: ' ${LocaleKeys.pagination_of.tr()} '),
          TextSpan(text: '$totalItems', style: boldStyle),
          TextSpan(text: ' $itemLabel'),
        ],
      ),
    );
  }
}

class _PageControls extends StatelessWidget {
  const _PageControls({
    required this.pageEntries,
    required this.currentPage,
    required this.hasPrevious,
    required this.hasNext,
    required this.colorScheme,
    required this.onPrevious,
    required this.onNext,
    required this.onPageSelected,
  });

  final List<_PageEntry> pageEntries;
  final int currentPage;
  final bool hasPrevious;
  final bool hasNext;
  final ColorScheme colorScheme;
  final VoidCallback onPrevious;
  final VoidCallback onNext;
  final ValueChanged<int> onPageSelected;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (hasPrevious) ...[
          _NavIconButton(
            icon: Icons.chevron_left_rounded,
            onPressed: onPrevious,
            tooltip: LocaleKeys.pagination_previous.tr(),
          ),
          const SizedBox(width: 4),
        ],
        ...pageEntries.map((entry) {
          if (entry.isEllipsis) {
            return const Padding(
              padding: EdgeInsets.symmetric(horizontal: 6),
              child: Text('…', style: TextStyle(fontSize: 16, height: 1)),
            );
          }

          final pageIndex = entry.page! - 1;
          final isActive = pageIndex == currentPage;

          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 2),
            child: _PageNumberButton(
              label: '${entry.page}',
              isActive: isActive,
              enabled: !isActive,
              colorScheme: colorScheme,
              onPressed: () => onPageSelected(pageIndex),
            ),
          );
        }),
        if (hasNext) ...[
          const SizedBox(width: 4),
          _NavIconButton(
            icon: Icons.chevron_right_rounded,
            onPressed: onNext,
            tooltip: LocaleKeys.pagination_next.tr(),
          ),
        ],
      ],
    );
  }
}

class _NavIconButton extends StatelessWidget {
  const _NavIconButton({
    required this.icon,
    required this.onPressed,
    required this.tooltip,
  });

  final IconData icon;
  final VoidCallback onPressed;
  final String tooltip;

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme.onSurfaceVariant;

    return IconButton(
      onPressed: onPressed,
      tooltip: tooltip,
      visualDensity: VisualDensity.compact,
      icon: Icon(icon, size: 22, color: color),
    );
  }
}

class _PageNumberButton extends StatelessWidget {
  const _PageNumberButton({
    required this.label,
    required this.isActive,
    required this.enabled,
    required this.colorScheme,
    required this.onPressed,
  });

  final String label;
  final bool isActive;
  final bool enabled;
  final ColorScheme colorScheme;
  final VoidCallback onPressed;

  static const _size = 36.0;

  @override
  Widget build(BuildContext context) {
    final textStyle = Theme.of(context).textTheme.labelLarge?.copyWith(
          fontWeight: isActive ? FontWeight.w600 : FontWeight.w500,
          color: isActive
              ? colorScheme.onPrimaryContainer
              : colorScheme.onSurfaceVariant,
        );

    return Material(
      color: isActive
          ? colorScheme.primaryContainer
          : Colors.transparent,
      shape: const CircleBorder(),
      child: InkWell(
        onTap: enabled ? onPressed : null,
        customBorder: const CircleBorder(),
        child: SizedBox(
          width: _size,
          height: _size,
          child: Center(
            child: Text(label, style: textStyle),
          ),
        ),
      ),
    );
  }
}

class _PageEntry {
  const _PageEntry.page(this.page) : isEllipsis = false;

  const _PageEntry.ellipsis() : page = null, isEllipsis = true;

  final int? page;
  final bool isEllipsis;
}
