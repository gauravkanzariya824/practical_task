abstract class AudioEvent {}

class SetAudioSourceEvent extends AudioEvent {
  final String audioUrl;
  SetAudioSourceEvent(this.audioUrl);
}

class PlayPauseEvent extends AudioEvent {
  final bool shouldPlay;
  PlayPauseEvent(this.shouldPlay);
}

class UpdatePositionEvent extends AudioEvent {
  final Duration position;
  UpdatePositionEvent(this.position);
}

class ChangeSpeedEvent extends AudioEvent {
  final double speed;
  ChangeSpeedEvent(this.speed);
}

class SeekEvent extends AudioEvent {
  final Duration position;
  SeekEvent(this.position);
}

class UpdatePlayerStateEvent extends AudioEvent {
  final bool isPlaying;
  final Duration duration;
  final Duration position;
  UpdatePlayerStateEvent(this.isPlaying, this.duration, this.position);
}
