class Endpoint {
  static const String login = '/api/auth/login';
  static const String validateOtp = '/api/auth/otp/validate';
  static const String refreshToken = '/api/auth/refresh-token';
  static const String notifications = '/notifications/';
  static const String scheduledNotifications = '/scheduled-notifications/';
  static const String approvalNotifications = '/approval-notifications/';
  static const String approveApprovalNotification =
      '/approval-notifications/{id}/approve';
  static const String rejectApprovalNotification =
      '/approval-notifications/{id}/reject';
}
