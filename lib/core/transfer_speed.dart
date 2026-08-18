/// Umsteige-Tempo (spec 4.8): a surcharge on top of a station's official
/// minimum transfer time, not an absolute value.
enum TransferSpeed {
  slow,
  normal,
  fast;

  Duration get surcharge => switch (this) {
        TransferSpeed.slow => const Duration(minutes: 5),
        TransferSpeed.normal => const Duration(minutes: 2),
        TransferSpeed.fast => Duration.zero,
      };
}
