/// Native lifecycle of the temporary share host and foreground transfer.
/// The platform owns Activity/URI grants; application owns when to reserve,
/// promote, release, return or background that host.
abstract interface class ShareHandoffPort {
  Future<bool> reserve();
  Future<bool> promote();
  Future<void> release();
  Future<void> returnToSource();
  Future<void> backgroundTransfer();
  Future<bool> settleForeground();
}
