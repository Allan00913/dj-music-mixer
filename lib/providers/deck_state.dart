import 'package:flutter/foundation.dart';
import 'package:equatable/equatable.dart';

enum PlaybackState { stopped, playing, paused, loading }

class DeckState extends Equatable {
  final String id;
  final String? trackPath;
  final String trackTitle;
  final String artist;
  final Duration position;
  final Duration duration;
  final PlaybackState playbackState;
  final double volume;
  final double pitch;
  final double bpm;
  final bool isLooping;
  final List<HotCue> hotCues;
  final double? cuePoint;

  const DeckState({
    required this.id,
    this.trackPath,
    this.trackTitle = '',
    this.artist = '',
    this.position = Duration.zero,
    this.duration = Duration.zero,
    this.playbackState = PlaybackState.stopped,
    this.volume = 0.75,
    this.pitch = 0.0,
    this.bpm = 120.0,
    this.isLooping = false,
    this.hotCues = const [],
    this.cuePoint,
  });

  DeckState copyWith({
    String? id,
    String? trackPath,
    String? trackTitle,
    String? artist,
    Duration? position,
    Duration? duration,
    PlaybackState? playbackState,
    double? volume,
    double? pitch,
    double? bpm,
    bool? isLooping,
    List<HotCue>? hotCues,
    double? cuePoint,
  }) {
    return DeckState(
      id: id ?? this.id,
      trackPath: trackPath ?? this.trackPath,
      trackTitle: trackTitle ?? this.trackTitle,
      artist: artist ?? this.artist,
      position: position ?? this.position,
      duration: duration ?? this.duration,
      playbackState: playbackState ?? this.playbackState,
      volume: volume ?? this.volume,
      pitch: pitch ?? this.pitch,
      bpm: bpm ?? this.bpm,
      isLooping: isLooping ?? this.isLooping,
      hotCues: hotCues ?? this.hotCues,
      cuePoint: cuePoint ?? this.cuePoint,
    );
  }

  double get progress {
    if (duration.inMilliseconds == 0) return 0;
    return position.inMilliseconds / duration.inMilliseconds;
  }

  @override
  List<Object?> get props => [
        id,
        trackPath,
        trackTitle,
        artist,
        position,
        duration,
        playbackState,
        volume,
        pitch,
        bpm,
        isLooping,
        hotCues,
        cuePoint,
      ];
}

class HotCue extends Equatable {
  final int index;
  final Duration? position;
  final String? label;
  final bool isActive;

  const HotCue({
    required this.index,
    this.position,
    this.label,
    this.isActive = false,
  });

  HotCue copyWith({
    int? index,
    Duration? position,
    String? label,
    bool? isActive,
  }) {
    return HotCue(
      index: index ?? this.index,
      position: position ?? this.position,
      label: label ?? this.label,
      isActive: isActive ?? this.isActive,
    );
  }

  @override
  List<Object?> get props => [index, position, label, isActive];
}