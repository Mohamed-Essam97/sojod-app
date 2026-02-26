import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/theme/app_tokens.dart';
import '../../../../core/localization/app_localizations.dart';
import '../../../../core/routing/app_router.dart';
import '../cubits/quran_list_cubit.dart';

class QuranTabScreen extends StatelessWidget {
  const QuranTabScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final initialTab = GoRouterState.of(context).uri.queryParameters['tab'] ?? 'surah';
    int tabIndex = 0;
    if (initialTab == 'juz') tabIndex = 1;
    if (initialTab == 'pages') tabIndex = 2;

    return BlocProvider(
      create: (_) => QuranListCubit()..load(tabIndex),
      child: _QuranTabView(initialIndex: tabIndex),
    );
  }
}

class _QuranTabView extends StatefulWidget {
  final int initialIndex;

  const _QuranTabView({required this.initialIndex});

  @override
  State<_QuranTabView> createState() => _QuranTabViewState();
}

class _QuranTabViewState extends State<_QuranTabView> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this, initialIndex: widget.initialIndex);
    _tabController.addListener(() {
      context.read<QuranListCubit>().load(_tabController.index);
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.translate('quran')),
        bottom: TabBar(
          controller: _tabController,
          tabs: [
            Tab(text: l10n.translate('surahs')),
            Tab(text: l10n.translate('juz')),
            Tab(text: l10n.translate('pages')),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _SurahList(),
          _JuzList(),
          _PageList(),
        ],
      ),
    );
  }
}

class _SurahList extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<QuranListCubit, QuranListState>(
      builder: (context, state) {
        if (state.surahs.isEmpty && !state.loading) {
          return const Center(child: CircularProgressIndicator());
        }
        return ListView.builder(
          padding: const EdgeInsets.all(AppTokens.spacingMd),
          itemCount: state.surahs.length,
          itemBuilder: (context, i) {
            final s = state.surahs[i];
            return ListTile(
              leading: CircleAvatar(
                child: Text('${s.number}'),
              ),
              title: Text(s.nameArabic, textDirection: TextDirection.rtl),
              subtitle: Text(s.nameEnglish),
              trailing: Text('${s.ayahCount} ${context.l10n.translate('ayah')}'),
              onTap: () => context.push(AppRouter.readerPath(surahNumber: s.number, ayahNumber: 1)),
            );
          },
        );
      },
    );
  }
}

class _JuzList extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.all(AppTokens.spacingMd),
      itemCount: 30,
      itemBuilder: (context, i) {
        final juz = i + 1;
        return ListTile(
          leading: CircleAvatar(child: Text('$juz')),
          title: Text('${context.l10n.translate('juz')} $juz'),
          onTap: () => context.push(AppRouter.readerPath(juz: juz)),
        );
      },
    );
  }
}

class _PageList extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.all(AppTokens.spacingMd),
      itemCount: 604,
      itemBuilder: (context, i) {
        final page = i + 1;
        return ListTile(
          leading: CircleAvatar(child: Text('$page')),
          title: Text('${context.l10n.translate('pages')} $page'),
          onTap: () => context.push(AppRouter.readerPath(page: page)),
        );
      },
    );
  }
}
