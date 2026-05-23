enum NotificationPermissionResult {
  granted,
  // can still be requested again
  denied,
  // user must open app settings to grant
  permanentlyDenied,
}
