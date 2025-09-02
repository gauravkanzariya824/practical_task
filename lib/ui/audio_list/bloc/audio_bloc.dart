import 'package:bloc/bloc.dart';
import 'package:just_audio/just_audio.dart';
import 'audio_event.dart';
import 'audio_state.dart';

class AudioBloc extends Bloc<AudioEvent, AudioState> {
  final AudioPlayer _audioPlayer = AudioPlayer();

  AudioBloc() : super(AudioState.initial()) {
    on<PlayPauseEvent>((event, emit) async {
      try {
        if (event.shouldPlay) {
          await _audioPlayer.play();
        } else {
          await _audioPlayer.pause();
        }
      } catch (e) {
        emit(state.copyWith(error: 'Failed to toggle playback: $e'));
      }
    });

    on<SetAudioSourceEvent>((event, emit) async {
      try {
        await _audioPlayer.setUrl(event.audioUrl);
        emit(state.copyWith(
          duration: _audioPlayer.duration ?? Duration.zero,
          position: Duration.zero,
          isPlaying: false,
          error: null,
        ));
      } catch (e) {
        emit(state.copyWith(error: 'Failed to set audio source: $e'));
      }
    });

    on<UpdatePositionEvent>((event, emit) {
      emit(state.copyWith(position: event.position));
    });

    on<ChangeSpeedEvent>((event, emit) async {
      try {
        await _audioPlayer.setSpeed(event.speed);
        emit(state.copyWith(playbackSpeed: event.speed));
      } catch (e) {
        emit(state.copyWith(error: 'Failed to change speed: $e'));
      }
    });

    on<SeekEvent>((event, emit) async {
      try {
        await _audioPlayer.seek(event.position);
        emit(state.copyWith(position: event.position));
      } catch (e) {
        emit(state.copyWith(error: 'Failed to seek: $e'));
      }
    });
    on<UpdatePlayerStateEvent>((event, emit) {
      emit(state.copyWith(
        isPlaying: event.isPlaying,
        duration: event.duration,
        position: event.position,
      ));
    });

    _audioPlayer.playerStateStream.listen((playerState) {
      final isPlaying = playerState.playing;
      final duration = _audioPlayer.duration ?? Duration.zero;
      final position = _audioPlayer.position;
      add(UpdatePlayerStateEvent(isPlaying, duration, position));
    });

    _audioPlayer.positionStream.listen((position) {
      add(UpdatePositionEvent(position));
    });

    _audioPlayer.durationStream.listen((duration) {
      if (duration != null) {
        add(UpdatePlayerStateEvent(state.isPlaying, duration, state.position));
      }
    });
  }

  Future<void> setAudioSource(String url) async {
    add(SetAudioSourceEvent(url));
  }

  void seek(Duration position) {
    add(SeekEvent(position));
  }

  @override
  Future<void> close() {
    _audioPlayer.dispose();
    return super.close();
  }
}
