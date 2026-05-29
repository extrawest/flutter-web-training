import 'package:flutter/material.dart';
import 'package:flutter_web_training/common/services/app_bootstrapper.dart';
import 'package:flutter_web_training/common/services/sentry_service.dart';

// TODO: hide on prod before public release (dev-only or behind a flag).
class SentryDebugPanel extends StatelessWidget {
  const SentryDebugPanel({super.key});

  @override
  Widget build(BuildContext context) {
    if (!SentryService.isEnabled) {
      return const SizedBox.shrink();
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const Divider(),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
          child: Text(
            'DEBUG (${flutterFlavor.name})',
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  letterSpacing: 1.2,
                  color: Theme.of(context).colorScheme.outline,
                ),
          ),
        ),
        ListTile(
          leading: Icon(Icons.bug_report, color: Theme.of(context).colorScheme.error),
          title: const Text('Send test error'),
          subtitle: const Text('Reports to Sentry'),
          onTap: () => _sendTestError(context),
        ),
      ],
    );
  }

  Future<void> _sendTestError(BuildContext context) async {
    try {
      triggerSentryTestError();
    } catch (e, st) {
      await SentryService.captureException(
        e,
        st,
        method: 'SentryDebugPanel._sendTestError',
      );

      if (!context.mounted) {
        return;
      }

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Test error sent to Sentry')),
      );
    }
  }
}
