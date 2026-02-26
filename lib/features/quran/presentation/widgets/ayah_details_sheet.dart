import 'package:flutter/material.dart';

import '../../../../core/theme/app_tokens.dart';
import '../../../../core/localization/app_localizations.dart';
import '../../domain/entities/ayah_entity.dart';
import 'ayah_action_bar.dart';

class AyahDetailsSheet extends StatelessWidget {
  final AyahEntity ayah;

  const AyahDetailsSheet({super.key, required this.ayah});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return DraggableScrollableSheet(
      initialChildSize: 0.7,
      minChildSize: 0.5,
      maxChildSize: 0.95,
      expand: false,
      builder: (context, scrollController) {
        return SingleChildScrollView(
          controller: scrollController,
          padding: const EdgeInsets.all(AppTokens.spacingMd),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisSize: MainAxisSize.min,
            children: [
              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: Theme.of(context).dividerColor,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              const SizedBox(height: AppTokens.spacingLg),
              Text(
                ayah.text,
                style: const TextStyle(
                  fontFamily: AppTokens.fontFamily,
                  fontSize: 26,
                  height: 1.9,
                ),
                textDirection: TextDirection.rtl,
              ),
              if (ayah.translation != null) ...[
                const SizedBox(height: AppTokens.spacingMd),
                Text(
                  ayah.translation!,
                  style: Theme.of(context).textTheme.bodyLarge,
                ),
              ],
              if (ayah.tafsir != null) ...[
                const SizedBox(height: AppTokens.spacingMd),
                Text(
                  l10n.translate('tafsir'),
                  style: Theme.of(context).textTheme.titleSmall,
                ),
                const SizedBox(height: AppTokens.spacingSm),
                Text(
                  ayah.tafsir!,
                  style: const TextStyle(
                    fontFamily: AppTokens.tafsirFontFamily,
                    fontSize: 16,
                    height: 1.6,
                  ),
                  textDirection: TextDirection.rtl,
                ),
              ],
              const SizedBox(height: AppTokens.spacingLg),
              AyahActionBar(ayah: ayah, compact: false),
            ],
          ),
        );
      },
    );
  }
}
