import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_web_training/common/assets.dart';
import 'package:flutter_web_training/common/router.dart';
import 'package:flutter_web_training/common/services/user_avatars_precache.dart';
import 'package:flutter_web_training/common/widgets/app_brand_icon.dart';
import 'package:flutter_web_training/features/app_update/cubit/app_version_cubit.dart';
import 'package:flutter_web_training/features/users/repositories/users_repository.dart';
import 'package:flutter_web_training/generated/generated.dart';
import 'package:go_router/go_router.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _bootstrap());
  }

  Future<void> _bootstrap() async {
    if (!mounted) {
      return;
    }

    precacheImages(context);
    precacheSvgs();

    await Future.wait([
      precacheFirstPageUserAvatars(
        context: context,
        usersRepository: context.read<UsersRepository>(),
      ),
      context.read<AppVersionCubit>().initializeAndCheckVersion(),
    ]);

    if (!mounted) {
      return;
    }

    final status = context.read<AppVersionCubit>().state;
    if (status.isUpdateRequired) {
      context.go(appUpdateRequiredRoute);
      return;
    }

    context.go(usersRoute);
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final isNarrow = MediaQuery.sizeOf(context).width < 600;
    final iconSize = isNarrow ? 72.0 : 48.0;
    final loaderSize = isNarrow ? 40.0 : 32.0;

    return Scaffold(
      backgroundColor: colorScheme.surface,
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: isNarrow ? 24 : 32),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                AppBrandIcon(size: iconSize),
                SizedBox(height: isNarrow ? 32 : 28),
                Text(
                  LocaleKeys.app_title.tr(),
                  textAlign: TextAlign.center,
                  style: (isNarrow ? textTheme.headlineMedium : textTheme.headlineSmall)?.copyWith(
                    fontWeight: FontWeight.w700,
                    letterSpacing: -0.3,
                    color: colorScheme.onSurface,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  LocaleKeys.app_subtitle.tr(),
                  textAlign: TextAlign.center,
                  style: (isNarrow ? textTheme.bodyLarge : textTheme.bodyMedium)?.copyWith(
                    color: colorScheme.onSurfaceVariant,
                  ),
                ),
                SizedBox(height: isNarrow ? 48 : 40),
                SizedBox(
                  width: loaderSize,
                  height: loaderSize,
                  child: CircularProgressIndicator(
                    strokeWidth: isNarrow ? 3.5 : 3,
                    color: colorScheme.primary,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
