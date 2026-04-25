class AppConstants {
  AppConstants._();

  // App Info
  static const String appName = 'DJ Music Mixer';
  static const String appVersion = '1.0.0';
  
  // Audio Settings
  static const int sampleRate = 44100;
  static const int bufferSize = 256;
  static const double defaultVolume = 0.75;
  static const double minVolume = 0.0;
  static const double maxVolume = 1.0;
  
  // EQ Settings
  static const double defaultEqLowGain = 0.0;
  static const double defaultEqMidGain = 0.0;
  static const double defaultEqHighGain = 0.0;
  static const double eqGainRange = 12.0; // dB
  
  // Pitch/Speed Settings
  static const double defaultPitch = 0.0;
  static const double minPitch = -50.0;
  static const double maxPitch = 50.0;
  static const double pitchStep = 0.1;
  
  // BPM Settings
  static const double minBpm = 60.0;
  static const double maxBpm = 200.0;
  static const double defaultBpm = 120.0;
  
  // Effects Settings
  static const double defaultReverbMix = 0.0;
  static const double defaultDelayMix = 0.0;
  static const double defaultFilterFreq = 20000.0;
  static const double minFilterFreq = 20.0;
  static const double maxFilterFreq = 20000.0;
  
  // Hot Cues
  static const int maxHotCues = 8;
  
  // Sampler
  static const int samplerPads = 16;
  
  // Channels
  static const int numChannels = 4;
  
  // Recording
  static const String recordingFormat = 'mp3';
  static const int recordingBitrate = 192;
  
  // Multiplayer
  static const String defaultServerUrl = 'http://localhost:3000';
  static const int maxPlayers = 4;
  
  // UI
  static const double borderRadius = 12.0;
  static const double smallBorderRadius = 8.0;
  static const double faderHeight = 200.0;
  static const double knobSize = 60.0;
  static const double buttonSize = 48.0;
}