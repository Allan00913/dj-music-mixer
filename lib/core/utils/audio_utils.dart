import 'dart:math';

class AudioUtils {
  AudioUtils._();

  static double logToLinear(double db) {
    return pow(10, db / 20).toDouble();
  }

  static double linearToLog(double linear) {
    if (linear <= 0) return -80.0;
    return 20 * log(linear) / ln10;
  }

  static double dbToLinear(double db) {
    return pow(10, db / 20).toDouble();
  }

  static double linearToDb(double linear) {
    if (linear <= 0.00001) return -80.0;
    return 20 * log(linear) / ln10;
  }

  static double pitchToSpeed(double pitch) {
    return 1.0 + (pitch / 100);
  }

  static double speedToPitch(double speed) {
    return (speed - 1.0) * 100;
  }

  static double msToSamples(int ms, int sampleRate) {
    return (ms * sampleRate / 1000).roundToDouble();
  }

  static int samplesToMs(double samples, int sampleRate) {
    return (samples * 1000 / sampleRate).round();
  }

  static double calculateBpmFromMs(int intervalMs) {
    if (intervalMs <= 0) return 0;
    return 60000 / intervalMs;
  }

  static int calculateBeatIntervalMs(double bpm) {
    if (bpm <= 0) return 0;
    return (60000 / bpm).round();
  }

  static double equalPowerFade(double position, {bool equalPower = true}) {
    if (equalPower) {
      if (position < 0.5) {
        return sin(position * pi / 2);
      } else {
        return cos((position - 0.5) * pi / 2);
      }
    }
    return position;
  }

  static String formatDuration(Duration duration) {
    String twoDigits(int n) => n.toString().padLeft(2, '0');
    final minutes = twoDigits(duration.inMinutes.remainder(60));
    final seconds = twoDigits(duration.inSeconds.remainder(60));
    final millis = (duration.inMilliseconds.remainder(1000) ~/ 10).toString().padLeft(2, '0');
    if (duration.inHours > 0) {
      final hours = twoDigits(duration.inHours);
      return '$hours:$minutes:$seconds';
    }
    return '$minutes:$seconds.$millis';
  }

  static String formatBpm(double bpm) {
    return bpm.toStringAsFixed(1);
  }

  static String formatPitch(double pitch) {
    if (pitch > 0) {
      return '+${pitch.toStringAsFixed(1)}%';
    } else if (pitch < 0) {
      return '${pitch.toStringAsFixed(1)}%';
    }
    return '0%';
  }

  static String formatFrequency(double freq) {
    if (freq >= 1000) {
      return '${(freq / 1000).toStringAsFixed(1)}kHz';
    }
    return '${freq.toStringAsFixed(0)}Hz';
  }
}