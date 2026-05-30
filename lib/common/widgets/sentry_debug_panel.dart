import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_web_training/common/services/app_bootstrapper.dart';
import 'package:flutter_web_training/common/services/logger.dart';
import 'package:flutter_web_training/common/services/sentry_service.dart';
import 'package:flutter_web_training/generated/generated.dart';

class SentryDebugPanel extends StatelessWidget {
  const SentryDebugPanel({super.key});

  @override
  Widget build(BuildContext context) {
    if (!SentryService.isEnabled || !flutterFlavor.isDev) {
      return const SizedBox.shrink();
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const Divider(),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
          child: Text(
            LocaleKeys.debug_title.tr(),
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  letterSpacing: 1.2,
                  color: Theme.of(context).colorScheme.outline,
                ),
          ),
        ),
        ListTile(
          leading: Icon(Icons.bug_report, color: Theme.of(context).colorScheme.error),
          title: Text(LocaleKeys.debug_send_test_error.tr()),
          subtitle: Text(LocaleKeys.debug_reports_to_sentry.tr()),
          onTap: () => _sendTestError(context),
        ),
      ],
    );
  }

  Future<void> _sendTestError(BuildContext context) async {
    try {
      triggerSentryTestError();
    } catch (e, st) {
      log.severe('SentryDebugPanel._sendTestError', e, st);
      await SentryService.captureException(
        e,
        st,
        method: 'SentryDebugPanel._sendTestError',
      );

      if (!context.mounted) {
        return;
      }

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(LocaleKeys.debug_test_error_sent.tr())),
      );
    }
  }
}
