class AppConstants {
  // App Info
  static const String appName = 'BI-FAST Transfer';
  static const String appVersion = '1.0.0';
  
  // Transfer Limits
  static const double minTransferAmount = 10000.0;
  static const double maxTransferAmount = 50000000.0;
  static const double otpThreshold = 10000000.0;
  
  // OTP
  static const int otpLength = 6;
  static const int otpTimeout = 180;
  
  // Schedule Frequencies
  static const List<String> frequencies = [
    'Harian',
    'Mingguan',
    'Bulanan',
  ];
  
  // Days of Week
  static const List<String> daysOfWeek = [
    'Senin',
    'Selasa',
    'Rabu',
    'Kamis',
    'Jumat',
    'Sabtu',
    'Minggu',
  ];
  
  // Transfer Types
  static const String transferBiFast = 'BI-FAST';
  static const String transferOnline = 'Online';
  static const String transferRtgs = 'RTGS';
  
  // Transaction Status
  static const String statusSuccess = 'SUCCESS';
  static const String statusFailed = 'FAILED';
  static const String statusPending = 'PENDING';
  
  // Formatting
  static const String currencySymbol = 'IDR';
  static const String dateFormat = 'dd/MM/yyyy';
  static const String timeFormat = 'HH:mm';
  static const String dateTimeFormat = 'dd/MM/yyyy HH:mm';
}

// Spacing System
class Spacing {
  static const double xs = 4.0;
  static const double sm = 8.0;
  static const double md = 16.0;
  static const double lg = 24.0;
  static const double xl = 32.0;
  static const double xxl = 48.0;
}

// Border Radius System
class AppRadius {
  static const double sm = 8.0;
  static const double md = 12.0;
  static const double lg = 16.0;
  static const double xl = 24.0;
}