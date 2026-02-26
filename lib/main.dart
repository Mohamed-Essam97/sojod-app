import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import 'core/theme/app_theme.dart';
import 'core/localization/app_localizations.dart';
import 'core/di/injection.dart';
import 'core/routing/app_router.dart';
import 'features/audio/presentation/cubits/audio_cubit.dart';
import 'features/settings/domain/entities/settings_entity.dart';
import 'features/settings/presentation/cubits/settings_cubit.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initDependencies();
  runApp(const NoorApp());
}

class NoorApp extends StatelessWidget {
  const NoorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => AudioCubit()),
        BlocProvider(create: (_) => SettingsCubit()..load()),
      ],
      child: BlocBuilder<SettingsCubit, SettingsState>(
        buildWhen: (prev, curr) =>
            prev.themeMode != curr.themeMode || prev.locale != curr.locale,
        builder: (context, state) {
          final themeMode = state.themeMode == ThemeModeEnum.light
              ? ThemeMode.light
              : state.themeMode == ThemeModeEnum.dark
                  ? ThemeMode.dark
                  : ThemeMode.system;
          final locale = Locale(state.locale);
          return MaterialApp.router(
            title: 'Noor',
            debugShowCheckedModeBanner: false,
            theme: AppTheme.light(),
            darkTheme: AppTheme.dark(),
            themeMode: themeMode,
            locale: locale,
            supportedLocales: const [Locale('en'), Locale('ar')],
            localizationsDelegates: const [
              AppLocalizations.delegate,
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
            ],
            routerConfig: AppRouter.router,
          );
        },
      ),
    );
  }
}
