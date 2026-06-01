import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_web_training/common/widgets/responsive_layout_builder.dart';
import 'package:flutter_web_training/generated/generated.dart';
import 'package:responsive_builder/responsive_builder.dart' show ScreenBreakpoints;

class MasterDetailLayout extends StatelessWidget {
  const MasterDetailLayout({
    super.key,
    required this.masterBuilder,
    this.detail,
    this.masterWidth = 380,
    this.wideBreakpoint = 1160,
  });

  final Widget Function(bool isWide) masterBuilder;

  final Widget? detail;

  final double masterWidth;
  final double wideBreakpoint;

  @override
  Widget build(BuildContext context) {
    return ResponsiveLayoutBuilder(
      breakpoints: ScreenBreakpoints(
        watch: 300,
        tablet: wideBreakpoint,
        desktop: wideBreakpoint,
      ),
      mobile: (context) => masterBuilder(false),
      desktop: (context) {
        final colorScheme = Theme.of(context).colorScheme;

        return Row(
          children: [
            SizedBox(width: masterWidth, child: masterBuilder(true)),
            VerticalDivider(
              width: 1,
              color: colorScheme.onSurface.withValues(alpha: 0.08),
            ),
            Expanded(child: detail ?? const _DetailPlaceholder()),
          ],
        );
      },
    );
  }
}

class _DetailPlaceholder extends StatelessWidget {
  const _DetailPlaceholder();

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.touch_app_outlined,
            size: 48,
            color: colorScheme.onSurfaceVariant.withValues(alpha: 0.6),
          ),
          const SizedBox(height: 12),
          Text(
            LocaleKeys.common_select_to_view.tr(),
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                ),
          ),
        ],
      ),
    );
  }
}
