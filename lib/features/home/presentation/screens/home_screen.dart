import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/theme/app_tokens.dart';
import '../../../../core/localization/app_localizations.dart';
import '../../../../core/routing/app_router.dart';
import '../cubits/home_cubit.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => HomeCubit()..load(),
      child: const _HomeView(),
    );
  }
}

class _HomeView extends StatelessWidget {
  const _HomeView();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.translate('app_name'))),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppTokens.spacingMd),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            BlocBuilder<HomeCubit, HomeState>(
              buildWhen: (a, b) => a.lastRead != b.lastRead || a.dailyAyah != b.dailyAyah,
              builder: (context, state) {
                if (state.lastRead != null) {
                  return _ContinueReadingCard(
                    surahName: state.lastRead!.surahName,
                    ayahPreview: state.lastRead!.ayahPreview,
                    onTap: () => context.push(AppRouter.readerPath(
                      surahNumber: state.lastRead!.surahNumber,
                      ayahNumber: state.lastRead!.ayahNumber,
                    )),
                  );
                }
                return const SizedBox.shrink();
              },
            ),
            const SizedBox(height: AppTokens.spacingMd),
            BlocBuilder<HomeCubit, HomeState>(
              buildWhen: (a, b) => a.dailyAyah != b.dailyAyah,
              builder: (context, state) {
                final ayah = state.dailyAyah;
                if (ayah == null) return const SizedBox.shrink();
                return _DailyAyahCard(
                  ayah: ayah.text,
                  translation: ayah.translation ?? '',
                  surahName: ayah.surahNumber.toString(),
                  onTap: () => context.push(AppRouter.readerPath(
                    surahNumber: ayah.surahNumber,
                    ayahNumber: ayah.id,
                  )),
                );
              },
            ),
            const SizedBox(height: AppTokens.spacingLg),
            Text(
              l10n.translate('surahs'),
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: AppTokens.spacingSm),
            _ShortcutGrid(
              shortcuts: [
                _ShortcutItem(
                  icon: Icons.menu_book,
                  label: l10n.translate('surahs'),
                  onTap: () => context.go(AppRouter.quran),
                ),
                _ShortcutItem(
                  icon: Icons.format_list_numbered,
                  label: l10n.translate('juz'),
                  onTap: () => context.go('${AppRouter.quran}?tab=juz'),
                ),
                _ShortcutItem(
                  icon: Icons.pages,
                  label: l10n.translate('pages'),
                  onTap: () => context.go('${AppRouter.quran}?tab=pages'),
                ),
                _ShortcutItem(
                  icon: Icons.search,
                  label: l10n.translate('search'),
                  onTap: () => context.go(AppRouter.search),
                ),
                _ShortcutItem(
                  icon: Icons.bookmark,
                  label: l10n.translate('bookmarks'),
                  onTap: () => context.go(AppRouter.bookmarks),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _ContinueReadingCard extends StatelessWidget {
  final String surahName;
  final String ayahPreview;
  final VoidCallback onTap;

  const _ContinueReadingCard({
    required this.surahName,
    required this.ayahPreview,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Card(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppTokens.radiusMd),
        child: Padding(
          padding: const EdgeInsets.all(AppTokens.spacingMd),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(Icons.auto_stories, color: Theme.of(context).colorScheme.primary),
                  const SizedBox(width: AppTokens.spacingSm),
                  Text(
                    l10n.translate('continue_reading'),
                    style: Theme.of(context).textTheme.titleSmall?.copyWith(
                          color: Theme.of(context).colorScheme.primary,
                        ),
                  ),
                ],
              ),
              const SizedBox(height: AppTokens.spacingSm),
              Text(surahName, style: Theme.of(context).textTheme.titleMedium),
              const SizedBox(height: AppTokens.spacingXs),
              Text(
                ayahPreview,
                style: Theme.of(context).textTheme.bodySmall,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                textDirection: TextDirection.rtl,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _DailyAyahCard extends StatelessWidget {
  final String ayah;
  final String translation;
  final String surahName;
  final VoidCallback onTap;

  const _DailyAyahCard({
    required this.ayah,
    required this.translation,
    required this.surahName,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Card(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppTokens.radiusMd),
        child: Padding(
          padding: const EdgeInsets.all(AppTokens.spacingMd),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(Icons.wb_sunny_outlined, color: Theme.of(context).colorScheme.primary),
                  const SizedBox(width: AppTokens.spacingSm),
                  Text(
                    l10n.translate('daily_ayah'),
                    style: Theme.of(context).textTheme.titleSmall?.copyWith(
                          color: Theme.of(context).colorScheme.primary,
                        ),
                  ),
                ],
              ),
              const SizedBox(height: AppTokens.spacingMd),
              Text(
                ayah,
                style: const TextStyle(
                  fontFamily: AppTokens.fontFamily,
                  fontSize: 22,
                  height: 1.8,
                ),
                textDirection: TextDirection.rtl,
              ),
              const SizedBox(height: AppTokens.spacingSm),
              Text(
                translation,
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ShortcutGrid extends StatelessWidget {
  final List<_ShortcutItem> shortcuts;

  const _ShortcutGrid({required this.shortcuts});

  @override
  Widget build(BuildContext context) {
    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: 2,
      mainAxisSpacing: AppTokens.spacingSm,
      crossAxisSpacing: AppTokens.spacingSm,
      childAspectRatio: 1.5,
      children: shortcuts.map((s) => _ShortcutTile(item: s)).toList(),
    );
  }
}

class _ShortcutItem {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  _ShortcutItem({required this.icon, required this.label, required this.onTap});
}

class _ShortcutTile extends StatelessWidget {
  final _ShortcutItem item;

  const _ShortcutTile({required this.item});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: InkWell(
        onTap: item.onTap,
        borderRadius: BorderRadius.circular(AppTokens.radiusMd),
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(item.icon, size: 32, color: Theme.of(context).colorScheme.primary),
              const SizedBox(height: AppTokens.spacingSm),
              Text(item.label, style: Theme.of(context).textTheme.labelMedium),
            ],
          ),
        ),
      ),
    );
  }
}
