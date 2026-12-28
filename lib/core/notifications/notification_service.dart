import 'package:dio/dio.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:uuid/uuid.dart';

class NotificationService {
  NotificationService(this._dio);

  final Dio _dio;

  final _messaging = FirebaseMessaging.instance;

  static const _deviceIdKey = 'notification_device_id';

  Future<String> _getDeviceId() async {
    final prefs = await SharedPreferences.getInstance();

    final existingId = prefs.getString(_deviceIdKey);

    if (existingId != null) {
      return existingId;
    }

    final id = const Uuid().v4();

    await prefs.setString(_deviceIdKey, id);

    return id;
  }

  Future<void> registerDevice() async {
    final token = await _messaging.getToken();

    if (token == null) return;

    await _sendToken(token);
  }

  Future<void> _sendToken(String token) async {
    final deviceId = await _getDeviceId();

    final String deviceType;

    if (defaultTargetPlatform == TargetPlatform.android) {
      deviceType = 'android';
    } else if (defaultTargetPlatform == TargetPlatform.iOS) {
      deviceType = 'ios';
    } else {
      return;
    }

    await _dio.post(
      '/devices/register',
      data: {
        'device_id': deviceId,
        'fcm_token': token,
        'device_type': deviceType,
      },
    );
  }

  Future<void> updateToken(String token) async {
    await _sendToken(token);
  }
}