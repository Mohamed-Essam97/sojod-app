import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/theme/app_tokens.dart';
import '../../../../core/localization/app_localizations.dart';
import '../../domain/entities/settings_entity.dart';
import '../cubits/settings_cubit.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const _SettingsView();
  }
}

class _SettingsView extends StatelessWidget {
  const _SettingsView();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      appBar: AppBar(title: Text(l10n.translate('settings'))),
      body: BlocConsumer<SettingsCubit, SettingsState>(
        listener: (context, state) {
          if (state.themeChanged) {
            // Theme is applied via MaterialApp - we need to rebuild from main
            // The SettingsCubit will update the stream/value that main listens to
          }
        },
        builder: (context, state) {
          return ListView(
            padding: const EdgeInsets.all(AppTokens.spacingMd),
            children: [
              _SettingRow(
                title: l10n.translate('theme'),
                subtitle: _themeLabel(state.themeMode, l10n),
                child: SizedBox(
                  width: 140,
                  child: DropdownButton<ThemeModeEnum>(
                    value: state.themeMode,
                    isExpanded: true,
                    items: [
                      DropdownMenuItem(value: ThemeModeEnum.light, child: Text(l10n.translate('light'))),
                      DropdownMenuItem(value: ThemeModeEnum.dark, child: Text(l10n.translate('dark'))),
                      DropdownMenuItem(value: ThemeModeEnum.system, child: Text(l10n.translate('system'))),
                    ],
                    onChanged: (v) => v != null && context.read<SettingsCubit>().setTheme(v),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: AppTokens.spacingSm),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(l10n.translate('font_size'), style: Theme.of(context).textTheme.titleMedium),
                        Text('${state.fontSize.round()}', style: Theme.of(context).textTheme.bodySmall),
                      ],
                    ),
                    Slider(
                      value: state.fontSize,
                      min: AppTokens.quranFontSizeMin,
                      max: AppTokens.quranFontSizeMax,
                      divisions: 9,
                      onChanged: (v) => context.read<SettingsCubit>().setFontSize(v),
                    ),
                  ],
                ),
              ),
              if (state.reciters.isNotEmpty)
                _SettingRow(
                  title: l10n.translate('reciter'),
                  subtitle: state.reciters[state.reciterId] ?? state.reciterId,
                  child: SizedBox(
                    width: 200,
                    child: DropdownButton<String>(
                      value: state.reciterId,
                      isExpanded: true,
                      items: state.reciters.entries
                          .map((e) => DropdownMenuItem(value: e.key, child: Text(e.value, overflow: TextOverflow.ellipsis)))
                          .toList(),
                      onChanged: (v) => v != null && context.read<SettingsCubit>().setReciter(v),
                    ),
                  ),
                ),
              _SettingRow(
                title: l10n.translate('language'),
                subtitle: state.locale == 'ar' ? l10n.translate('arabic') : l10n.translate('english'),
                child: SizedBox(
                  width: 120,
                  child: DropdownButton<String>(
                    value: state.locale,
                    isExpanded: true,
                    items: [
                      DropdownMenuItem(value: 'en', child: Text(l10n.translate('english'))),
                      DropdownMenuItem(value: 'ar', child: Text(l10n.translate('arabic'))),
                    ],
                    onChanged: (v) => v != null && context.read<SettingsCubit>().setLocale(v),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  String _themeLabel(ThemeModeEnum mode, AppLocalizations l10n) {
    switch (mode) {
      case ThemeModeEnum.light:
        return l10n.translate('light');
      case ThemeModeEnum.dark:
        return l10n.translate('dark');
      case ThemeModeEnum.system:
        return l10n.translate('system');
    }
  }
}

class _SettingRow extends StatelessWidget {
  final String title;
  final String subtitle;
  final Widget child;

  const _SettingRow({
    required this.title,
    required this.subtitle,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppTokens.spacingSm),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: Theme.of(context).textTheme.titleMedium),
                const SizedBox(height: 4),
                Text(subtitle, style: Theme.of(context).textTheme.bodySmall),
              ],
            ),
          ),
          child,
        ],
      ),
    );
  }
}
