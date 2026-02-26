import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/theme/app_tokens.dart';
import '../cubits/audio_cubit.dart';

class AudioMiniPlayer extends StatelessWidget {
  const AudioMiniPlayer({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AudioCubit, AudioState>(
      buildWhen: (a, b) => a.currentAyah != b.currentAyah || a.isPlaying != b.isPlaying,
      builder: (context, state) {
        if (state.currentAyah == null) return const SizedBox.shrink();

        final ayah = state.currentAyah!;
        return Container(
          padding: const EdgeInsets.symmetric(
            horizontal: AppTokens.spacingMd,
            vertical: AppTokens.spacingSm,
          ),
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.surfaceContainerHighest,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.1),
                blurRadius: 8,
                offset: const Offset(0, -2),
              ),
            ],
          ),
          child: SafeArea(
            top: false,
            child: Row(
              children: [
                IconButton(
                  icon: Icon(state.isPlaying ? Icons.pause_circle_filled : Icons.play_circle_filled),
                  iconSize: 40,
                  color: Theme.of(context).colorScheme.primary,
                  onPressed: () => context.read<AudioCubit>().togglePlayPause(),
                ),
                Expanded(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '${ayah.surahNumber}:${ayah.id}',
                        style: Theme.of(context).textTheme.labelMedium,
                      ),
                      Text(
                        ayah.text,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        textDirection: TextDirection.rtl,
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                    ],
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.skip_previous),
                  onPressed: () => context.read<AudioCubit>().previous(),
                ),
                IconButton(
                  icon: const Icon(Icons.skip_next),
                  onPressed: () => context.read<AudioCubit>().next(),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
