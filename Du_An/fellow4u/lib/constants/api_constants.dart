import 'dart:io' show Platform;
import 'package:flutter/foundation.dart' show kIsWeb;

class ApiConstants {
  /// ============================================
  /// CONFIGURE YOUR BACKEND URL HERE
  /// ============================================
  /// If you are using a PHYSICAL DEVICE (real phone),
  /// replace the value below with your computer's
  /// local IP address, e.g.:
  ///   static const String customBaseUrl = 'http://192.168.1.5:5000';
  ///
  /// Leave as null to use platform defaults:
  ///   Web        -> localhost:5000
  ///   Android    -> 10.0.2.2:5000 (emulator)
  ///   iOS        -> localhost:5000
  static const String customBaseUrl = 'http://192.168.70.1:5000';

  static String get baseUrl {
    if (customBaseUrl.isNotEmpty) {
      return customBaseUrl;
    }
    if (kIsWeb) return 'http://localhost:5000';
    if (Platform.isAndroid) return 'http://10.0.2.2:5000';
    if (Platform.isIOS) return 'http://localhost:5000';
    return 'http://localhost:5000';
  }

  // Keep a slightly longer timeout to avoid spurious 15s timeouts on slow networks
  static const Duration timeout = Duration(seconds: 30);

  static String get authRegister => '/api/auth/register';
  static String get authLogin => '/api/auth/login';

  static String get journeys => '/api/journeys';
  static String get experiences => '/api/experiences';
  static String get tours => '/api/tours';
  static String get toursFeatured => '/api/tours/featured';
  static String get blogs => '/api/blogs';
  static String get attractions => '/api/attractions';
  static String get bookings => '/api/bookings';
  static String get notifications => '/api/notifications';
  static String get photos => '/api/photos';
  static String get chats => '/api/chats';

  static String usersById(String id) => '/api/users/$id';
  static String get usersProfile => '/api/users/profile';
  static String get usersRoleGuide => '/api/users/role/guide';
  static String get usersPassword => '/api/users/password';
  static String get search => '/api/search';
  static String chatsMessages(String chatId) => '/api/chats/$chatId/messages';
}

