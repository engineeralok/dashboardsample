import 'package:flutter/cupertino.dart';
import 'package:flutter/services.dart';
import 'core/di/injection.dart';
import 'core/routes/app_router.dart';
import 'core/theme/app_theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await setupDependencies();
  runApp(const MinakoDashApp());
}

class MinakoDashApp extends StatelessWidget {
  const MinakoDashApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Detect system brightness for theme mode using platform dispatcher
    final brightness =
        WidgetsBinding.instance.platformDispatcher.platformBrightness;
    final theme = AppTheme.getTheme(brightness);
    final statusBarStyle = AppTheme.getStatusBarStyle(brightness);

    // Set status bar style
    SystemChrome.setSystemUIOverlayStyle(statusBarStyle);

    return CupertinoApp.router(
      title: 'Minako Dash',
      debugShowCheckedModeBanner: false,
      theme: theme,
      routerConfig: AppRouter.router,
      // Enable haptic feedback support
      localizationsDelegates: const [DefaultCupertinoLocalizations.delegate],
    );
  }
}
