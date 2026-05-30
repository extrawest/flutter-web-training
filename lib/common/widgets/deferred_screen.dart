import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_web_training/generated/generated.dart';

/// Loads a deferred screen once opened
class DeferredScreen extends StatefulWidget {
  const DeferredScreen({
    super.key,
    required this.libraryLoader,
    required this.screenBuilder,
    this.loading,
  });

  final Future<void> Function() libraryLoader;
  final Widget Function() screenBuilder;
  final Widget? loading;

  @override
  State<DeferredScreen> createState() => _DeferredScreenState();
}

class _DeferredScreenState extends State<DeferredScreen> {
  late final Future<void> _loadFuture = widget.libraryLoader();

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<void>(
      future: _loadFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState != ConnectionState.done) {
          return widget.loading ??
              const Center(child: CircularProgressIndicator());
        }
        if (snapshot.hasError) {
          return Center(
            child: Text(LocaleKeys.common_load_failed.tr(args: ['${snapshot.error}'])),
          );
        }
        return widget.screenBuilder();
      },
    );
  }
}
