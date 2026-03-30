import 'dart:math';

import 'package:flutter/material.dart';
import 'package:share_plus/share_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthRepository {
  AuthRepository._internal();

  static final AuthRepository _instance = AuthRepository._internal();
  factory AuthRepository() => _instance;

  static const _keyEmail = 'user_email';
  static const _keyName = 'user_name';
  static const _keyGender = 'user_gender';
  static const _keyBirthDate = 'user_birth_date';
  static const _keyPhotoPath = 'user_photo_path';
  static const _adminMail = 'admin@mail.ru';

  late SharedPreferences _prefs;
  late SharePlus _sharePlus;
  String? _unverifiedEmail;
  String? _lastGeneratedOtp;

  Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
    _sharePlus = SharePlus.instance;
  }

  String? get adminEmail => _adminMail;
  String? get currentUserEmail => _unverifiedEmail;
  String? get verifiedUserEmail => _prefs.getString(_keyEmail) ?? _adminMail;
  String? get userName => _prefs.getString(_keyName);
  String? get gender => _prefs.getString(_keyGender);
  DateTime? get birthDate {
    final dateStr = _prefs.getString(_keyBirthDate);
    return dateStr != null ? DateTime.tryParse(dateStr) : null;
  }
  String? get userPhotoPath => _prefs.getString(_keyPhotoPath);

  void saveEmail(String email) => _unverifiedEmail = email.trim();

  Future<void> savePersonalInfo({
    required String name,
    required String gender,
    required DateTime birthDate,
  }) async {
    await _prefs.setString(_keyName, name.trim());
    await _prefs.setString(_keyGender, gender);
    await _prefs.setString(_keyBirthDate, birthDate.toIso8601String());
  }

  Future<void> savePhotoPath(String path) async {
    await _prefs.setString(_keyPhotoPath, path);
  }

  Future<void> logout() async {
    await _prefs.remove(_keyEmail);
    await _prefs.remove(_keyName);
    await _prefs.remove(_keyGender);
    await _prefs.remove(_keyBirthDate);
    await _prefs.remove(_keyPhotoPath);
  }

  String generateOtp() {
    final code = 1000 + Random().nextInt(9000);
    _lastGeneratedOtp = code.toString();
    debugPrint('Сгенерированный OTP: $_lastGeneratedOtp');
    return _lastGeneratedOtp!;
  }

  Future<bool> verifyOtp(String code) async {
    if (_lastGeneratedOtp != code) return false;

    if (verifiedUserEmail != _adminMail) {
      await _prefs.setString(_keyEmail, _unverifiedEmail!.toLowerCase());
    }
    return true;
  }

  String getPairCode() {
    final code = 10000000 + Random().nextInt(90000000);
    return code.toString();
  }

  void share(String text) => _sharePlus.share(ShareParams(text: text));
}