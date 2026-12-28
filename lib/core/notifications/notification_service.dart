import 'dart:async';

import 'package:dio/dio.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:uuid/uuid.dart';

class NotificationService {
  NotificationService(this._dio);

  final Dio _dio;

  final _messaging = FirebaseMessaging.instance;

  final _localNotifications = FlutterLocalNotificationsPlugin();

  StreamSubscription<RemoteMessage>? _messageSubscription;

  static const _deviceIdKey = 'notification_device_id';

  static const _channel = AndroidNotificationChannel(
    'high_importance',
    'Important Notifications',
    description: 'Notifications from Lubab',
    importance: Importance.max,
  );

  Future<void> initialize() async {
    await _messaging.requestPermission(
      alert: true,
      badge: true,
      sound: true,
    );

    const settings = InitializationSettings(
      android: AndroidInitializationSettings(
        '@mipmap/ic_launcher',
      ),
      iOS: DarwinInitializationSettings(
        requestAlertPermission: false,
        requestBadgePermission: false,
        requestSoundPermission: false,
      ),
    );

    await _localNotifications.initialize(
      settings: settings,
    );

    await _localNotifications
        .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin>()
        ?.createNotificationChannel(_channel);

    _messageSubscription ??=
        FirebaseMessaging.onMessage.listen(
      _showNotification,
    );
  }

  Future<void> _showNotification(RemoteMessage message) async {
    final notification = message.notification;

    if (notification == null) return;

    await _localNotifications.show(
      id: notification.hashCode,
      title: notification.title,
      body: notification.body,
      notificationDetails: const NotificationDetails(
        android: AndroidNotificationDetails(
          'high_importance',
          'Important Notifications',
          channelDescription: 'Notifications from Lubab',
          importance: Importance.max,
          priority: Priority.high,
          icon: '@mipmap/ic_launcher',
        ),
        iOS: DarwinNotificationDetails(),
      ),
    );
  }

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

  Future<void> unregisterDevice() async {
  final deviceId = await _getDeviceId();

  await _dio.delete(
    '/devices/unregister',
    data: {
      'device_id': deviceId,
    },
  );
}
}