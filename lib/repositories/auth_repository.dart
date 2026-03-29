import 'dart:math';

import 'package:shared_preferences/shared_preferences.dart';

class AuthRepository {
  AuthRepository._internal();

  static final AuthRepository _instance = AuthRepository._internal();
  factory AuthRepository() => _instance;

  static const _keyEmail = 'user_email';
  late SharedPreferences _prefs;
  String? _lastGeneratedOtp;

  Future<void> init() async => _prefs = await SharedPreferences.getInstance();

  String? get currentUserEmail => _prefs.getString(_keyEmail);

  Future<bool> saveEmail(String email) async {
    return await _prefs.setString(_keyEmail, email.toLowerCase().trim());
  }

  Future<bool> logout() async => await _prefs.remove(_keyEmail);

  String generateOtp() {
    final code = 1000 + Random().nextInt(9000);
    _lastGeneratedOtp = code.toString();
    return _lastGeneratedOtp!;
  }

  bool verifyOtp(String code) => _lastGeneratedOtp == code;
}