import 'package:checout_trainer/l10n/l10n.dart';
import 'package:checout_trainer/models/training.dart';
import 'package:checout_trainer/pages/checkouts.dart';
import 'package:checout_trainer/pages/home.dart';
import 'package:checout_trainer/pages/progress.dart';
import 'package:checout_trainer/pages/settings.dart';
import 'package:checout_trainer/pages/trainer.dart';
import 'package:checout_trainer/repositories/custom_checkout_repository.dart';
import 'package:checout_trainer/repositories/gamification_repository.dart';
import 'package:checout_trainer/repositories/settings_repository.dart';
import 'package:checout_trainer/repositories/statistics_repository.dart';
import 'package:checout_trainer/theme/app_theme.dart';
import 'package:checout_trainer/widgets/ui.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
  SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle.light);

  final routes = CustomCheckoutRepository();
  final settings = SettingsRepository();
  final statistics = StatisticsRepository();
  final gamification = GamificationRepository();
  await Future.wait([
    routes.initCheckouts(),
    settings.init(),
    statistics.init(),
    gamification.init(),
  ]);

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider.value(value: routes),
        ChangeNotifierProvider.value(value: settings),
        ChangeNotifierProvider.value(value: statistics),
        ChangeNotifierProvider.value(value: gamification),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      onGenerateTitle: (context) => context.l10n.appTitle,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      theme: AppTheme.darkTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.dark,
      home: const MainShell(),
      routes: {
        '/trainer': (context) => const TrainerPage(mode: TrainingMode.quick),
        '/settings': (context) => const SettingsPage(),
      },
    );
  }
}

class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _index = 0;

  void _select(int i) {
    if (i == _index) return;
    setState(() => _index = i);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _index,
        children: [
          HomePage(onOpenProgress: () => _select(2)),
          const CheckoutsPage(),
          const ProgressPage(),
        ],
      ),
      bottomNavigationBar: _TabBar(index: _index, onSelect: _select),
    );
  }
}

class _TabBar extends StatelessWidget {
  const _TabBar({required this.index, required this.onSelect});

  final int index;
  final ValueChanged<int> onSelect;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final items = [
      (Icons.adjust_rounded, l.tabTrain),
      (Icons.format_list_numbered_rounded, l.tabCheckouts),
      (Icons.insights_rounded, l.tabProgress),
    ];
    return Container(
      decoration: const BoxDecoration(
        color: AppColors.richBlack,
        border: Border(top: BorderSide(color: AppColors.gunmetal, width: 0.5)),
      ),
      child: SafeArea(
        top: false,
        child: SizedBox(
          height: 58,
          child: Row(
            children: [
              for (var i = 0; i < items.length; i++)
                Expanded(
                  child: Pressable(
                    onTap: () => onSelect(i),
                    scale: 0.92,
                    semanticLabel: items[i].$2,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          items[i].$1,
                          size: 26,
                          color: i == index ? AppColors.pureWhite : AppColors.faintGrey,
                        ),
                        const SizedBox(height: 3),
                        Text(
                          items[i].$2,
                          style: AppText.caption.copyWith(
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                            color: i == index ? AppColors.pureWhite : AppColors.faintGrey,
                          ),
                        ),
                        const SizedBox(height: 3),
                        AnimatedContainer(
                          duration: const Duration(milliseconds: 200),
                          width: i == index ? 16 : 0,
                          height: 3,
                          decoration: BoxDecoration(
                            color: AppColors.crimsonRed,
                            borderRadius: BorderRadius.circular(2),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
