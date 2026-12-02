import 'package:coin_live_tracker/fetures/weather/presentation/bolc/weather_bloc.dart';
import 'package:coin_live_tracker/fetures/weather/presentation/bolc/weather_event.dart';
import 'package:coin_live_tracker/fetures/weather/presentation/bolc/weather_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import 'core/di/injection_container.dart' as di;
import 'core/theme/app_theme.dart';
import 'core/utils/responsive.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await di.init();
  runApp(const StarterApp());
}

/// Root widget for projects built on `flutter_clean_starter`.
class StarterApp extends StatelessWidget {
  const StarterApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Clean Starter',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.system,
      home: const TemplateReadyPage(),
    );
  }
}

/// Minimal placeholder screen confirming Clean Architecture template readiness.
///
/// Replace `home` in [StarterApp] with your first feature page once your team
/// starts building `lib/features/<feature_name>/`.
class TemplateReadyPage extends StatelessWidget {
  const TemplateReadyPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Flutter Clean Starter')),
      body: ResponsiveLayout(
        mobileBuilder: (context) => const _ReadinessContent(
          layoutLabel: 'Mobile Layout',
          maxWidth: 420,
        ),
        tabletBuilder: (context) => const _ReadinessContent(
          layoutLabel: 'Tablet Layout',
          maxWidth: 640,
        ),
        desktopBuilder: (context) => const _ReadinessContent(
          layoutLabel: 'Desktop Layout',
          maxWidth: 820,
        ),
      ),
    );
  }
}

class _ReadinessContent extends StatelessWidget {
  const _ReadinessContent({required this.layoutLabel, required this.maxWidth});

  final String layoutLabel;
  final double maxWidth;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return BlocProvider(
      create: (_) => di.sl<WeatherBloc>()..add(FetchWeatherEvent()),
      child: BlocBuilder<WeatherBloc, WeatherState>(
        builder: (context, state) {
          return switch (state) {
            WeatherInitial() || WeatherLoading() => const Center(
              child: CircularProgressIndicator(),
            ),
            WeatherError(:final message) => Center(child: Text(message)),
            WeatherSuccess(:final data) => Text(
              '${data.current.temperature}${data.units.temperature}',
            ),
          };
        },
      ),
    );
  }
}
