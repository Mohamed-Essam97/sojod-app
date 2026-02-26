import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../features/home/presentation/screens/home_screen.dart';
import '../../features/quran/presentation/screens/quran_tab_screen.dart';
import '../../features/quran/presentation/screens/reader_screen.dart';
import '../../features/search/presentation/screens/search_screen.dart';
import '../../features/bookmarks/presentation/screens/bookmarks_screen.dart';
import '../../features/settings/presentation/screens/settings_screen.dart';

class AppRouter {
  static const String home = '/';
  static const String quran = '/quran';
  static const String search = '/search';
  static const String bookmarks = '/bookmarks';
  static const String settings = '/settings';
  static const String reader = '/reader';

  static String readerPath({
    int? surahNumber,
    int? ayahNumber,
    int? page,
    int? juz,
  }) {
    final params = <String>[];
    if (surahNumber != null) params.add('surah=$surahNumber');
    if (ayahNumber != null) params.add('ayah=$ayahNumber');
    if (page != null) params.add('page=$page');
    if (juz != null) params.add('juz=$juz');
    return '$reader?${params.join('&')}';
  }

  static final GoRouter router = GoRouter(
    initialLocation: home,
    routes: [
      ShellRoute(
        builder: (context, state, child) => MainShell(child: child),
        routes: [
          GoRoute(
            path: home,
            pageBuilder: (context, state) => const NoTransitionPage(
              child: HomeScreen(),
            ),
          ),
          GoRoute(
            path: quran,
            pageBuilder: (context, state) => const NoTransitionPage(
              child: QuranTabScreen(),
            ),
          ),
          GoRoute(
            path: search,
            pageBuilder: (context, state) => const NoTransitionPage(
              child: SearchScreen(),
            ),
          ),
          GoRoute(
            path: bookmarks,
            pageBuilder: (context, state) => const NoTransitionPage(
              child: BookmarksScreen(),
            ),
          ),
          GoRoute(
            path: settings,
            pageBuilder: (context, state) => const NoTransitionPage(
              child: SettingsScreen(),
            ),
          ),
        ],
      ),
      GoRoute(
        path: reader,
        pageBuilder: (context, state) {
          final params = state.uri.queryParameters;
          return MaterialPage(
            child: ReaderScreen(
              surahNumber: int.tryParse(params['surah'] ?? '') ?? 1,
              ayahNumber: int.tryParse(params['ayah'] ?? '') ?? 1,
              page: int.tryParse(params['page'] ?? ''),
              juz: int.tryParse(params['juz'] ?? ''),
            ),
          );
        },
      ),
    ],
  );
}

class MainShell extends StatelessWidget {
  final Widget child;

  const MainShell({super.key, required this.child});

  int _selectedIndex(BuildContext context) {
    final loc = GoRouterState.of(context).uri.path;
    if (loc.startsWith('/quran')) return 1;
    if (loc.startsWith('/search')) return 2;
    if (loc.startsWith('/bookmarks')) return 3;
    if (loc.startsWith('/settings')) return 4;
    return 0;
  }

  void _onTap(BuildContext context, int index) {
    switch (index) {
      case 0:
        context.go(AppRouter.home);
        break;
      case 1:
        context.go(AppRouter.quran);
        break;
      case 2:
        context.go(AppRouter.search);
        break;
      case 3:
        context.go(AppRouter.bookmarks);
        break;
      case 4:
        context.go(AppRouter.settings);
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: child,
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex(context),
        onDestinationSelected: (i) => _onTap(context, i),
        destinations: [
          NavigationDestination(
            icon: const Icon(Icons.home_outlined),
            selectedIcon: const Icon(Icons.home),
            label: 'Home',
          ),
          NavigationDestination(
            icon: const Icon(Icons.menu_book_outlined),
            selectedIcon: const Icon(Icons.menu_book),
            label: 'Qur\'an',
          ),
          NavigationDestination(
            icon: const Icon(Icons.search_outlined),
            selectedIcon: const Icon(Icons.search),
            label: 'Search',
          ),
          NavigationDestination(
            icon: const Icon(Icons.bookmark_outline),
            selectedIcon: const Icon(Icons.bookmark),
            label: 'Bookmarks',
          ),
          NavigationDestination(
            icon: const Icon(Icons.settings_outlined),
            selectedIcon: const Icon(Icons.settings),
            label: 'Settings',
          ),
        ],
      ),
    );
  }
}
