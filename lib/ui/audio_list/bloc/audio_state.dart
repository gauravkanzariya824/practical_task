import 'package:equatable/equatable.dart';

class AudioState extends Equatable {
  final bool isPlaying;
  final Duration position;
  final Duration duration;
  final double playbackSpeed;
  final String? error;

  const AudioState({
    required this.isPlaying,
    required this.position,
    required this.duration,
    required this.playbackSpeed,
    this.error,
  });

  factory AudioState.initial() => const AudioState(
        isPlaying: false,
        position: Duration.zero,
        duration: Duration.zero,
        playbackSpeed: 1.0,
        error: null,
      );

  AudioState copyWith({
    bool? isPlaying,
    Duration? position,
    Duration? duration,
    double? playbackSpeed,
    String? error,
  }) {
    return AudioState(
      isPlaying: isPlaying ?? this.isPlaying,
      position: position ?? this.position,
      duration: duration ?? this.duration,
      playbackSpeed: playbackSpeed ?? this.playbackSpeed,
      error: error ?? this.error,
    );
  }

  @override
  List<Object?> get props => [isPlaying, position, duration, playbackSpeed, error];
}
