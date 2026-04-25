import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/theme/colors.dart';
import '../../core/constants/app_constants.dart';
import '../../core/utils/audio_utils.dart';
import '../../widgets/common/dj_slider.dart';
import '../../widgets/common/dj_knob.dart';
import '../../widgets/common/dj_button.dart';
import '../../widgets/common/vu_meter_widget.dart';
import '../../features/deck/widgets/vinyl_widget.dart';
import '../../features/deck/widgets/waveform_widget.dart';
import '../../features/deck/widgets/hotcue_widget.dart';
import '../../features/mixer/widgets/crossfader.dart';
import '../../providers/deck_state.dart';
import '../../providers/mixer_state.dart';

class DeckScreen extends ConsumerStatefulWidget {
  const DeckScreen({super.key});

  @override
  ConsumerState<DeckScreen> createState() => _DeckScreenState();
}

class _DeckScreenState extends ConsumerState<DeckScreen> {
  @override
  Widget build(BuildContext context) {
    final deck = ref.watch(deckProvider);
    final mixer = ref.watch(mixerProvider);

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('DJ Music Mixer'),
        actions: [
          IconButton(
            icon: const Icon(Icons.library_music),
            onPressed: () => _openLibrary(),
          ),
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () => _openSettings(),
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                _buildHeader(deck),
                const SizedBox(height: 16),
                _buildWaveform(deck),
                const SizedBox(height: 16),
                _buildMainDeck(deck, mixer),
                const SizedBox(height: 16),
                _buildHotCues(deck),
                const SizedBox(height: 16),
                _buildMixerPanel(mixer),
                const SizedBox(height: 16),
                _buildCrossfader(mixer),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(DeckState deck) {
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                deck.trackTitle.isNotEmpty ? deck.trackTitle : 'No Track Loaded',
                style: TextStyle(
                  color: AppColors.textPrimary,
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 4),
              Text(
                deck.artist.isNotEmpty ? deck.artist : 'Tap to load music',
                style: TextStyle(
                  color: AppColors.textSecondary,
                  fontSize: 14,
                ),
              ),
            ],
          ),
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Text(
            '${deck.bpm.toStringAsFixed(1)} BPM',
            style: TextStyle(
              color: AppColors.primary,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildWaveform(DeckState deck) {
    return WaveformWidget(
      progress: deck.progress,
      height: 60,
    );
  }

  Widget _buildMainDeck(DeckState deck, MixerState mixer) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 180,
          child: Column(
            children: [
              VinylWidget(
                isPlaying: deck.playbackState == PlaybackState.playing,
                size: 160,
              ),
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  DjButton(
                    icon: Icons.skip_previous,
                    onPressed: () => _skipToStart(),
                    size: 40,
                  ),
                  const SizedBox(width: 8),
                  DjButton(
                    icon: deck.playbackState == PlaybackState.playing
                        ? Icons.pause
                        : Icons.play_arrow,
                    isActive: deck.playbackState == PlaybackState.playing,
                    onPressed: () => _togglePlayback(),
                    size: 56,
                  ),
                  const SizedBox(width: 8),
                  DjButton(
                    icon: Icons.stop,
                    onPressed: () => _stop(),
                    size: 40,
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              children: [
                Text(
                  AudioUtils.formatDuration(deck.position),
                  style: TextStyle(
                    color: AppColors.textPrimary,
                    fontSize: 24,
                    fontWeight: FontWeight.w300,
                    fontFamily: 'monospace',
                  ),
                ),
                Text(
                  AudioUtils.formatDuration(deck.duration),
                  style: TextStyle(
                    color: AppColors.textMuted,
                    fontSize: 14,
                    fontFamily: 'monospace',
                  ),
                ),
                const SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'PITCH',
                      style: TextStyle(
                        color: AppColors.textMuted,
                        fontSize: 10,
                      ),
                    ),
                    const SizedBox(width: 8),
                    DjKnob(
                      value: (deck.pitch + 50) / 100,
                      onChanged: (v) => _setPitch((v - 0.5) * 100),
                      min: 0,
                      max: 100,
                      color: AppColors.primary,
                      size: 50,
                      biPolar: true,
                      showValue: true,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildHotCues(DeckState deck) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'HOT CUES',
          style: TextStyle(
            color: AppColors.textMuted,
            fontSize: 12,
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 8),
        HotCueWidget(
          hotCues: deck.hotCues,
          onHotCuePressed: (index) => _onHotCuePressed(index),
          onHotCueLongPressed: (index) => _onHotCueLongPressed(index),
        ),
      ],
    );
  }

  Widget _buildMixerPanel(MixerState mixer) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'MIXER',
          style: TextStyle(
            color: AppColors.textMuted,
            fontSize: 12,
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 8),
        SizedBox(
          height: 280,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: mixer.channels.length,
            itemBuilder: (context, index) {
              final channel = mixer.channels[index];
              return Padding(
                padding: const EdgeInsets.only(right: 8),
                child: _buildChannelFader(channel, index),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildChannelFader(ChannelState channel, int index) {
    final channelNames = ['DRUMS', 'VOCALS', 'INST', 'LOOP'];
    
    return Container(
      width: 70,
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            channelNames[index],
            style: TextStyle(
              color: AppColors.textSecondary,
              fontSize: 10,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 8),
          DjSlider(
            value: channel.volume,
            onChanged: (v) => _setChannelVolume(index, v),
            activeColor: _getChannelColor(index),
            showValue: true,
          ),
          const SizedBox(height: 8),
          DjKnob(
            value: channel.eqLow,
            onChanged: (v) => _setChannelEq(index, 'low', v),
            label: 'LOW',
            color: _getChannelColor(index),
            size: 36,
          ),
          const SizedBox(height: 4),
          DjKnob(
            value: channel.eqMid,
            onChanged: (v) => _setChannelEq(index, 'mid', v),
            label: 'MID',
            color: _getChannelColor(index),
            size: 36,
          ),
          const SizedBox(height: 4),
          DjKnob(
            value: channel.eqHigh,
            onChanged: (v) => _setChannelEq(index, 'high', v),
            label: 'HIGH',
            color: _getChannelColor(index),
            size: 36,
          ),
        ],
      ),
    );
  }

  Widget _buildCrossfader(MixerState mixer) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'CROSSFADER',
          style: TextStyle(
            color: AppColors.textMuted,
            fontSize: 12,
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 8),
        CrossfaderWidget(
          position: mixer.crossfaderPosition,
          onChanged: _setCrossfader,
          curve: mixer.crossfaderCurve,
        ),
      ],
    );
  }

  Color _getChannelColor(int index) {
    const colors = [
      AppColors.channelDrums,
      AppColors.channelVocals,
      AppColors.channelInst,
      AppColors.channelLoop,
    ];
    return colors[index % colors.length];
  }

  void _openLibrary() {}
  void _openSettings() {}
  void _skipToStart() {}
  void _togglePlayback() {}
  void _stop() {}
  void _setPitch(double value) {}
  void _onHotCuePressed(int index) {}
  void _onHotCueLongPressed(int index) {}
  void _setChannelVolume(int index, double value) {}
  void _setChannelEq(int index, String band, double value) {}
  void _setCrossfader(double value) {}
}

final deckProvider = StateNotifierProvider<DeckNotifier, DeckState>((ref) {
  return DeckNotifier();
});

final mixerProvider = StateNotifierProvider<MixerNotifier, MixerState>((ref) {
  return MixerNotifier();
});

class DeckNotifier extends StateNotifier<DeckState> {
  DeckNotifier() : super(DeckState(id: 'deck-a'));

  void loadTrack(String path, String title, String artist) {
    state = state.copyWith(
      trackPath: path,
      trackTitle: title,
      artist: artist,
    );
  }

  void play() {
    state = state.copyWith(playbackState: PlaybackState.playing);
  }

  void pause() {
    state = state.copyWith(playbackState: PlaybackState.paused);
  }

  void stop() {
    state = state.copyWith(
      playbackState: PlaybackState.stopped,
      position: Duration.zero,
    );
  }

  void seek(Duration position) {
    state = state.copyWith(position: position);
  }

  void setVolume(double volume) {
    state = state.copyWith(volume: volume);
  }

  void setPitch(double pitch) {
    state = state.copyWith(pitch: pitch);
  }

  void setBpm(double bpm) {
    state = state.copyWith(bpm: bpm);
  }

  void toggleLoop() {
    state = state.copyWith(isLooping: !state.isLooping);
  }

  void setHotCue(int index, Duration position, String? label) {
    final cues = List<HotCue>.from(state.hotCues);
    if (index < cues.length) {
      cues[index] = cues[index].copyWith(position: position, label: label);
    } else {
      cues.add(HotCue(index: index, position: position, label: label));
    }
    state = state.copyWith(hotCues: cues);
  }

  void triggerHotCue(int index) {
    final cues = state.hotCues;
    if (index < cues.length && cues[index].position != null) {
      seek(cues[index].position!);
    }
  }
}

class MixerNotifier extends StateNotifier<MixerState> {
  MixerNotifier() : super(
    MixerState(
      channels: List.generate(
        4,
        (i) => ChannelState(index: i),
      ),
    ),
  );

  void setChannelVolume(int index, double volume) {
    final channels = List<ChannelState>.from(state.channels);
    if (index < channels.length) {
      channels[index] = channels[index].copyWith(volume: volume);
      state = state.copyWith(channels: channels);
    }
  }

  void setChannelEq(int index, String band, double value) {
    final channels = List<ChannelState>.from(state.channels);
    if (index < channels.length) {
      final channel = channels[index];
      switch (band) {
        case 'low':
          channels[index] = channel.copyWith(eqLow: value);
          break;
        case 'mid':
          channels[index] = channel.copyWith(eqMid: value);
          break;
        case 'high':
          channels[index] = channel.copyWith(eqHigh: value);
          break;
      }
      state = state.copyWith(channels: channels);
    }
  }

  void toggleChannelMute(int index) {
    final channels = List<ChannelState>.from(state.channels);
    if (index < channels.length) {
      channels[index] = channels[index].copyWith(
        isMuted: !channels[index].isMuted,
      );
      state = state.copyWith(channels: channels);
    }
  }

  void toggleChannelSolo(int index) {
    final channels = List<ChannelState>.from(state.channels);
    if (index < channels.length) {
      channels[index] = channels[index].copyWith(
        isSolo: !channels[index].isSolo,
      );
      state = state.copyWith(channels: channels);
    }
  }

  void setMasterVolume(double volume) {
    state = state.copyWith(masterVolume: volume);
  }

  void setCrossfader(double position) {
    state = state.copyWith(crossfaderPosition: position);
  }

  void setCrossfaderCurve(CrossfaderCurve curve) {
    state = state.copyWith(crossfaderCurve: curve);
  }
}