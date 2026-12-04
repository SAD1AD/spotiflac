enum AutoMixEffect { auto, crossfade, muffled, echo, pitch, custom }

enum AutoMixEntryMode { fullIntro, smartCue, beatMatch }

enum AutoMixFadeCurve { softSCurve, equalPower, linear }

int autoMixDurationFromJson(Object? value) =>
    value is num && value.isFinite && value > 0
        ? value.round().clamp(3, 60)
        : 0;

double autoMixSpeedFromJson(Object? value) =>
    value is num && value.isFinite ? value.toDouble().clamp(0.8, 1.2) : 1;

double autoMixPitchFromJson(Object? value) =>
    value is num && value.isFinite ? value.toDouble().clamp(-6, 6) : 0;

class AutoMixOptions {
  const AutoMixOptions({
    this.durationSeconds = 0,
    this.fadeInSeconds = 0,
    this.effect = AutoMixEffect.auto,
    this.entryMode = AutoMixEntryMode.smartCue,
    this.fadeCurve = AutoMixFadeCurve.softSCurve,
    this.albumGapless = true,
    this.bassSwap = true,
    this.echoOutOnMismatch = true,
    this.speed = 1,
    this.pitchSemitones = 0,
    this.echo = false,
    this.lowPass = false,
    this.deepMix = false,
  });

  /// Zero chooses a short musical overlap automatically.
  final int durationSeconds;
  /// Zero matches fade-out duration.
  final int fadeInSeconds;
  final AutoMixEffect effect;
  final AutoMixEntryMode entryMode;
  final AutoMixFadeCurve fadeCurve;
  final bool albumGapless;
  final bool bassSwap;
  final bool echoOutOnMismatch;
  final double speed;
  final double pitchSemitones;
  final bool echo;
  final bool lowPass;
  final bool deepMix;

  @override
  bool operator ==(Object other) =>
      other is AutoMixOptions &&
      (
        durationSeconds,
        fadeInSeconds,
        effect,
        entryMode,
        fadeCurve,
        albumGapless,
        bassSwap,
        echoOutOnMismatch,
        speed,
        pitchSemitones,
        echo,
        lowPass,
    deepMix,
      ) ==
          (
            other.durationSeconds,
            other.fadeInSeconds,
            other.effect,
            other.entryMode,
            other.fadeCurve,
            other.albumGapless,
            other.bassSwap,
            other.echoOutOnMismatch,
            other.speed,
            other.pitchSemitones,
            other.echo,
    
            other.lowPass,
    other.deepMix,
          );

  @override
  int get hashCode => Object.hash(
    durationSeconds,
    fadeInSeconds,
    effect,
    entryMode,
    fadeCurve,
    albumGapless,
    bassSwap,
    echoOutOnMismatch,
    speed,
    pitchSemitones,
    echo,
    lowPass,
    deepMix,
  );

  int get safeDurationSeconds => autoMixDurationFromJson(durationSeconds);
  int get safeFadeInSeconds => autoMixDurationFromJson(fadeInSeconds);
  double get effectiveSpeed =>
      effect == AutoMixEffect.custom ? autoMixSpeedFromJson(speed) : 1;
  double get effectivePitch =>
      effect == AutoMixEffect.custom || effect == AutoMixEffect.pitch
          ? autoMixPitchFromJson(pitchSemitones)
          : 0;
  bool get useEcho =>
      effect == AutoMixEffect.echo || effect == AutoMixEffect.custom && echo;
  bool get useLowPass =>
      effect == AutoMixEffect.muffled ||
      effect == AutoMixEffect.custom && lowPass;
  bool get hasEffects =>
      effectiveSpeed != 1 || effectivePitch != 0 || useEcho || useLowPass;

  double outroWindowOffset(Duration duration, double windowSeconds) {
    final seconds = duration.inMicroseconds / 1e6;
    final lookback =( safeDurationSeconds == 0
        ? windowSeconds
        : safeDurationSeconds + windowSeconds / 2) + (deepMix ? 6 : 0);
    return (seconds - lookback).clamp(0, double.infinity);
  }
}
