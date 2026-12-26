/// Application-facing transfer notification lifetime and progress sink.
/// The platform adapter owns service aggregation and throttling.
abstract interface class TransferNotifications {
  bool get shouldUpdate;
  void start({required String sessionId, required bool receiving});
  void stop(String sessionId);
  void update({
    required String sessionId,
    required int currentBytes,
    required int totalBytes,
    required int? startTime,
    required int? endTime,
  });
}
