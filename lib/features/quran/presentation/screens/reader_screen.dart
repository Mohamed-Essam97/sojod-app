import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/theme/app_tokens.dart';
import '../../../../core/di/injection.dart';
import '../../../../core/utils/result.dart';
import '../../../settings/domain/repositories/settings_repository.dart';
import '../../domain/entities/ayah_entity.dart';
import '../cubits/reader_cubit.dart';
import '../widgets/ayah_details_sheet.dart';
import '../widgets/ayah_action_bar.dart';
import '../../../audio/presentation/widgets/audio_mini_player.dart';

class ReaderScreen extends StatelessWidget {
  final int surahNumber;
  final int ayahNumber;
  final int? page;
  final int? juz;

  const ReaderScreen({
    super.key,
    required this.surahNumber,
    required this.ayahNumber,
    this.page,
    this.juz,
  });

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => ReaderCubit()
        ..load(
          surahNumber: surahNumber,
          ayahNumber: ayahNumber,
          page: page,
          juz: juz,
        ),
      child: _ReaderView(
        initialSurah: surahNumber,
        initialAyah: ayahNumber,
        initialPage: page,
        initialJuz: juz,
      ),
    );
  }
}

class _ReaderView extends StatefulWidget {
  final int initialSurah;
  final int initialAyah;
  final int? initialPage;
  final int? initialJuz;

  const _ReaderView({
    required this.initialSurah,
    required this.initialAyah,
    this.initialPage,
    this.initialJuz,
  });

  @override
  State<_ReaderView> createState() => _ReaderViewState();
}

class _ReaderViewState extends State<_ReaderView> {
  bool _showTafsir = false;
  double _fontSize = AppTokens.quranFontSizeDefault;

  @override
  void initState() {
    super.initState();
    sl<SettingsRepository>().getSettings().then((r) {
      r.when(
        success: (s) => setState(() => _fontSize = s.quranFontSize),
        error: (_) {},
      );
    });
  }

  void _openAyahSheet(AyahEntity ayah) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (ctx) => AyahDetailsSheet(ayah: ayah),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.pop(),
        ),
        title: BlocBuilder<ReaderCubit, ReaderState>(
          buildWhen: (a, b) => a.surahName != b.surahName,
          builder: (context, state) => Text(state.surahName),
        ),
        actions: [
          IconButton(
            icon: Icon(_showTafsir ? Icons.menu_book : Icons.menu_book_outlined),
            onPressed: () => setState(() => _showTafsir = !_showTafsir),
          ),
        ],
      ),
      body: BlocConsumer<ReaderCubit, ReaderState>(
        listener: (context, state) {
          if (state.shouldSaveLastRead) {
            sl<SettingsRepository>().saveLastRead(state.lastReadEntity!);
          }
        },
        builder: (context, state) {
          if (state.loading) {
            return const Center(child: CircularProgressIndicator());
          }
          return Column(
            children: [
              Expanded(
                child: ListView.builder(
                  padding: const EdgeInsets.all(AppTokens.spacingMd),
                  itemCount: state.ayahs.length,
                  itemBuilder: (context, i) {
                    final ayah = state.ayahs[i];
                    return _AyahTile(
                      ayah: ayah,
                      fontSize: _fontSize,
                      showTafsir: _showTafsir,
                      onTap: () => _openAyahSheet(ayah),
                    );
                  },
                ),
              ),
              const AudioMiniPlayer(),
            ],
          );
        },
      ),
    );
  }
}

class _AyahTile extends StatelessWidget {
  final AyahEntity ayah;
  final double fontSize;
  final bool showTafsir;
  final VoidCallback onTap;

  const _AyahTile({
    required this.ayah,
    required this.fontSize,
    required this.showTafsir,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: AppTokens.spacingMd),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppTokens.radiusMd),
        child: Padding(
          padding: const EdgeInsets.all(AppTokens.spacingMd),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: Theme.of(context).colorScheme.primaryContainer.withValues(alpha: 0.5),
                      borderRadius: BorderRadius.circular(AppTokens.radiusSm),
                    ),
                    child: Text('${ayah.id}', style: Theme.of(context).textTheme.labelSmall),
                  ),
                ],
              ),
              const SizedBox(height: AppTokens.spacingSm),
              Text(
                ayah.text,
                style: TextStyle(
                  fontFamily: AppTokens.fontFamily,
                  fontSize: fontSize,
                  height: 1.9,
                ),
                textDirection: TextDirection.rtl,
              ),
              if (ayah.translation != null && ayah.translation!.isNotEmpty) ...[
                const SizedBox(height: AppTokens.spacingSm),
                Text(
                  ayah.translation!,
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              ],
              if (showTafsir && ayah.tafsir != null && ayah.tafsir!.isNotEmpty) ...[
                const SizedBox(height: AppTokens.spacingSm),
                Container(
                  padding: const EdgeInsets.all(AppTokens.spacingSm),
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.surfaceContainerHighest.withValues(alpha: 0.5),
                    borderRadius: BorderRadius.circular(AppTokens.radiusSm),
                  ),
                  child: Text(
                    ayah.tafsir!,
                    style: TextStyle(
                      fontFamily: AppTokens.tafsirFontFamily,
                      fontSize: 14,
                      height: 1.6,
                    ),
                    textDirection: TextDirection.rtl,
                  ),
                ),
              ],
              const SizedBox(height: AppTokens.spacingSm),
              const Divider(height: 1),
              const SizedBox(height: AppTokens.spacingXs),
              AyahActionBar(ayah: ayah, compact: true),
            ],
          ),
        ),
      ),
    );
  }
}
