import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/theme/app_tokens.dart';
import '../../../../core/localization/app_localizations.dart';
import '../../../../core/routing/app_router.dart';
import '../cubits/search_cubit.dart';

class SearchScreen extends StatelessWidget {
  const SearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => SearchCubit(),
      child: const _SearchView(),
    );
  }
}

class _SearchView extends StatefulWidget {
  const _SearchView();

  @override
  State<_SearchView> createState() => _SearchViewState();
}

class _SearchViewState extends State<_SearchView> {
  final _controller = TextEditingController();
  final _focusNode = FocusNode();

  @override
  void dispose() {
    _controller.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.translate('search')),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(AppTokens.spacingMd),
            child: TextField(
              controller: _controller,
              focusNode: _focusNode,
              decoration: InputDecoration(
                hintText: l10n.translate('search'),
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(AppTokens.radiusMd),
                ),
                filled: true,
              ),
              textDirection: TextDirection.rtl,
              onSubmitted: (q) => context.read<SearchCubit>().search(q),
            ),
          ),
          Expanded(
            child: BlocBuilder<SearchCubit, SearchState>(
              builder: (context, state) {
                if (state.loading) {
                  return const Center(child: CircularProgressIndicator());
                }
                if (state.query.isEmpty) {
                  return Center(
                    child: Text(
                      l10n.translate('search'),
                      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                            color: Theme.of(context).colorScheme.onSurfaceVariant,
                          ),
                    ),
                  );
                }
                if (state.results.isEmpty) {
                  return Center(child: Text(l10n.translate('no_results')));
                }
                return ListView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: AppTokens.spacingMd),
                  itemCount: state.results.length,
                  itemBuilder: (context, i) {
                    final ayah = state.results[i];
                    return ListTile(
                      title: Text(
                        ayah.text,
                        textDirection: TextDirection.rtl,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      subtitle: Text(
                        '${ayah.surahNumber}:${ayah.id}',
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                      onTap: () => context.push(
                        AppRouter.readerPath(surahNumber: ayah.surahNumber, ayahNumber: ayah.id),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
