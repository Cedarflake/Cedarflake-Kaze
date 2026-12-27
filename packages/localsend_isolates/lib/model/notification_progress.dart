/// A session snapshot sampled when the shared notification is ready to refresh.
typedef NotificationProgress = ({
  int currentBytes,
  int totalBytes,
  int? startTime,
  int? endTime,
  Duration? idle,
});
