import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:share_plus/share_plus.dart';

import '../../../../core/theme/app_tokens.dart';
import '../../../../core/localization/app_localizations.dart';
import '../../../../core/utils/result.dart';
import '../../domain/entities/ayah_entity.dart';
import '../../../bookmarks/domain/repositories/bookmark_repository.dart';
import '../../../../core/di/injection.dart';
import '../../../audio/presentation/cubits/audio_cubit.dart';

/// Compact action bar for ayah: copy, share, bookmark, play
class AyahActionBar extends StatelessWidget {
  final AyahEntity ayah;
  final bool compact;

  const AyahActionBar({super.key, required this.ayah, this.compact = true});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final color = Theme.of(context).colorScheme.primary;

    if (compact) {
      return Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          _BookmarkIconButton(ayah: ayah, color: color),
          IconButton(
            icon: const Icon(Icons.copy_outlined),
            onPressed: () => _copy(context, ayah, l10n),
            color: color,
            iconSize: 20,
          ),
          IconButton(
            icon: const Icon(Icons.share_outlined),
            onPressed: () => _share(ayah),
            color: color,
            iconSize: 20,
          ),
          IconButton(
            icon: const Icon(Icons.play_circle_outline),
            onPressed: () => context.read<AudioCubit>().playAyah(ayah),
            color: color,
            iconSize: 20,
          ),
        ],
      );
    }

    return Wrap(
      spacing: AppTokens.spacingSm,
      runSpacing: AppTokens.spacingSm,
      children: [
        _ActionButton(icon: Icons.copy, label: l10n.translate('copy'), onTap: () => _copy(context, ayah, l10n)),
        _ActionButton(icon: Icons.share, label: l10n.translate('share'), onTap: () => _share(ayah)),
        _BookmarkButton(ayah: ayah),
        _ActionButton(
          icon: Icons.play_circle_outline,
          label: l10n.translate('play_audio'),
          onTap: () => context.read<AudioCubit>().playAyah(ayah),
        ),
      ],
    );
  }

  void _copy(BuildContext context, AyahEntity ayah, AppLocalizations l10n) {
    Clipboard.setData(ClipboardData(text: ayah.text));
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(l10n.translate('copied'))),
    );
  }

  void _share(AyahEntity ayah) {
    Share.share(ayah.text);
  }
}

class _ActionButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _ActionButton({required this.icon, required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return FilledButton.icon(
      onPressed: onTap,
      icon: Icon(icon, size: 18),
      label: Text(label),
      style: FilledButton.styleFrom(
        padding: const EdgeInsets.symmetric(horizontal: AppTokens.spacingMd, vertical: AppTokens.spacingSm),
      ),
    );
  }
}

class _BookmarkIconButton extends StatefulWidget {
  final AyahEntity ayah;
  final Color color;

  const _BookmarkIconButton({required this.ayah, required this.color});

  @override
  State<_BookmarkIconButton> createState() => _BookmarkIconButtonState();
}

class _BookmarkIconButtonState extends State<_BookmarkIconButton> {
  bool _isBookmarked = false;

  @override
  void initState() {
    super.initState();
    _check();
  }

  Future<void> _check() async {
    final r = await sl<BookmarkRepository>().isBookmarked(widget.ayah.surahAyahKey);
    r.when(
      success: (v) => setState(() => _isBookmarked = v),
      error: (_) {},
    );
  }

  @override
  Widget build(BuildContext context) {
    return IconButton(
      icon: Icon(_isBookmarked ? Icons.bookmark : Icons.bookmark_outline, size: 20),
      onPressed: () async {
        if (_isBookmarked) {
          await sl<BookmarkRepository>().removeBookmark(widget.ayah.surahAyahKey);
        } else {
          await sl<BookmarkRepository>().addBookmark(widget.ayah);
        }
        setState(() => _isBookmarked = !_isBookmarked);
      },
      color: widget.color,
    );
  }
}

class _BookmarkButton extends StatefulWidget {
  final AyahEntity ayah;

  const _BookmarkButton({required this.ayah});

  @override
  State<_BookmarkButton> createState() => _BookmarkButtonState();
}

class _BookmarkButtonState extends State<_BookmarkButton> {
  bool _isBookmarked = false;

  @override
  void initState() {
    super.initState();
    _check();
  }

  Future<void> _check() async {
    final r = await sl<BookmarkRepository>().isBookmarked(widget.ayah.surahAyahKey);
    r.when(
      success: (v) => setState(() => _isBookmarked = v),
      error: (_) {},
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return FilledButton.icon(
      onPressed: () async {
        if (_isBookmarked) {
          await sl<BookmarkRepository>().removeBookmark(widget.ayah.surahAyahKey);
        } else {
          await sl<BookmarkRepository>().addBookmark(widget.ayah);
        }
        setState(() => _isBookmarked = !_isBookmarked);
      },
      icon: Icon(_isBookmarked ? Icons.bookmark : Icons.bookmark_outline, size: 18),
      label: Text(_isBookmarked ? l10n.translate('unbookmark') : l10n.translate('bookmark')),
      style: FilledButton.styleFrom(
        padding: const EdgeInsets.symmetric(horizontal: AppTokens.spacingMd, vertical: AppTokens.spacingSm),
      ),
    );
  }
}
