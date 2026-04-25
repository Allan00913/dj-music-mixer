import 'package:equatable/equatable.dart';

class MixerState extends Equatable {
  final List<ChannelState> channels;
  final double masterVolume;
  final double crossfaderPosition;
  final CrossfaderCurve crossfaderCurve;

  const MixerState({
    this.channels = const [],
    this.masterVolume = 0.75,
    this.crossfaderPosition = 0.5,
    this.crossfaderCurve = CrossfaderCurve.smooth,
  });

  MixerState copyWith({
    List<ChannelState>? channels,
    double? masterVolume,
    double? crossfaderPosition,
    CrossfaderCurve? crossfaderCurve,
  }) {
    return MixerState(
      channels: channels ?? this.channels,
      masterVolume: masterVolume ?? this.masterVolume,
      crossfaderPosition: crossfaderPosition ?? this.crossfaderPosition,
      crossfaderCurve: crossfaderCurve ?? this.crossfaderCurve,
    );
  }

  @override
  List<Object?> get props => [channels, masterVolume, crossfaderPosition, crossfaderCurve];
}

class ChannelState extends Equatable {
  final int index;
  final String name;
  final double volume;
  final double eqLow;
  final double eqMid;
  final double eqHigh;
  final double filterFreq;
  final FilterType filterType;
  final bool isMuted;
  final bool isSolo;

  const ChannelState({
    required this.index,
    this.name = '',
    this.volume = 0.75,
    this.eqLow = 0.0,
    this.eqMid = 0.0,
    this.eqHigh = 0.0,
    this.filterFreq = 20000.0,
    this.filterType = FilterType.none,
    this.isMuted = false,
    this.isSolo = false,
  });

  ChannelState copyWith({
    int? index,
    String? name,
    double? volume,
    double? eqLow,
    double? eqMid,
    double? eqHigh,
    double? filterFreq,
    FilterType? filterType,
    bool? isMuted,
    bool? isSolo,
  }) {
    return ChannelState(
      index: index ?? this.index,
      name: name ?? this.name,
      volume: volume ?? this.volume,
      eqLow: eqLow ?? this.eqLow,
      eqMid: eqMid ?? this.eqMid,
      eqHigh: eqHigh ?? this.eqHigh,
      filterFreq: filterFreq ?? this.filterFreq,
      filterType: filterType ?? this.filterType,
      isMuted: isMuted ?? this.isMuted,
      isSolo: isSolo ?? this.isSolo,
    );
  }

  @override
  List<Object?> get props => [
        index,
        name,
        volume,
        eqLow,
        eqMid,
        eqHigh,
        filterFreq,
        filterType,
        isMuted,
        isSolo,
      ];
}

enum FilterType { none, lowPass, highPass }

enum CrossfaderCurve { smooth, sharp }

enum ChannelType { drums, vocals, inst, loop }