import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:just_audio/just_audio.dart';

import '../../../../core/di/injection.dart';
import '../../../../core/utils/result.dart';
import '../../../quran/domain/entities/ayah_entity.dart';
import '../../../quran/domain/usecases/get_ayah_audio_url.dart';
import '../../../settings/domain/repositories/settings_repository.dart';

class AudioCubit extends Cubit<AudioState> {
  AudioCubit() : super(AudioState()) {
    _player.playerStateStream.listen((state) {
      if (state.processingState == ProcessingState.completed) {
        _playNext();
      }
    });
  }

  final _player = AudioPlayer();
  final _getUrl = sl<GetAyahAudioUrl>();
  final _settings = sl<SettingsRepository>();

  List<AyahEntity> _queue = [];
  int _currentIndex = 0;

  Future<void> playAyah(AyahEntity ayah) async {
    final settingsResult = await _settings.getSettings();
    final raw = settingsResult.when(
      success: (s) => s.reciterId,
      error: (_) => 'Alafasy_128kbps',
    );
    final reciterId = raw == 'alafasy' ? 'Alafasy_128kbps' : raw;

    final urlResult = await _getUrl(ayah.surahNumber, ayah.id, reciterId);
    urlResult.when(
      success: (url) async {
        _queue = [ayah];
        _currentIndex = 0;
        await _player.setUrl(url);
        await _player.play();
        emit(state.copyWith(
          currentAyah: ayah,
          isPlaying: true,
          queue: _queue,
        ));
      },
      error: (_) {},
    );
  }

  Future<void> playFromList(List<AyahEntity> ayahs, int startIndex) async {
    if (ayahs.isEmpty) return;
    final settingsResult = await _settings.getSettings();
    final raw = settingsResult.when(
      success: (s) => s.reciterId,
      error: (_) => 'Alafasy_128kbps',
    );
    final reciterId = raw == 'alafasy' ? 'Alafasy_128kbps' : raw;

    final ayah = ayahs[startIndex];
    final urlResult = await _getUrl(ayah.surahNumber, ayah.id, reciterId);
    urlResult.when(
      success: (url) async {
        _queue = ayahs;
        _currentIndex = startIndex;
        await _player.setUrl(url);
        await _player.play();
        emit(state.copyWith(
          currentAyah: ayah,
          isPlaying: true,
          queue: _queue,
          currentIndex: startIndex,
        ));
      },
      error: (_) {},
    );
  }

  Future<void> _playNext() async {
    if (_currentIndex + 1 >= _queue.length) {
      emit(state.copyWith(isPlaying: false, currentAyah: null));
      return;
    }
    _currentIndex++;
    await playFromList(_queue, _currentIndex);
  }

  Future<void> togglePlayPause() async {
    if (state.currentAyah == null) return;
    if (state.isPlaying) {
      await _player.pause();
    } else {
      await _player.play();
    }
    emit(state.copyWith(isPlaying: !state.isPlaying));
  }

  Future<void> next() async {
    await _playNext();
  }

  Future<void> previous() async {
    if (_currentIndex > 0) {
      _currentIndex--;
      await playFromList(_queue, _currentIndex);
    } else {
      await _player.seek(Duration.zero);
    }
  }

  Future<void> stop() async {
    await _player.stop();
    emit(AudioState());
  }

  @override
  Future<void> close() async {
    await _player.dispose();
    return super.close();
  }
}

class AudioState {
  final AyahEntity? currentAyah;
  final bool isPlaying;
  final List<AyahEntity> queue;
  final int currentIndex;

  AudioState({
    this.currentAyah,
    this.isPlaying = false,
    this.queue = const [],
    this.currentIndex = 0,
  });

  AudioState copyWith({
    AyahEntity? currentAyah,
    bool? isPlaying,
    List<AyahEntity>? queue,
    int? currentIndex,
  }) {
    return AudioState(
      currentAyah: currentAyah ?? this.currentAyah,
      isPlaying: isPlaying ?? this.isPlaying,
      queue: queue ?? this.queue,
      currentIndex: currentIndex ?? this.currentIndex,
    );
  }
}
