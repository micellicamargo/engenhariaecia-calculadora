import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:firebase_messaging/firebase_messaging.dart';

typedef OnTapUrl = Future<void> Function(String url);

class PushService {
  StreamSubscription<RemoteMessage>? _subOnMessage;
  StreamSubscription<RemoteMessage>? _subOnOpened;

  bool _initialized = false;

  /// Inicializa push SEM travar o app se estiver offline / sem Firebase / sem permissão.
  Future<void> init({OnTapUrl? onTapUrl}) async {
    if (_initialized) return;
    _initialized = true;

    // Cada etapa: tenta, mas não pode derrubar o app.
    await _safeStep('requestPermission', () async {
      await FirebaseMessaging.instance
          .requestPermission(alert: true, badge: true, sound: true)
          .timeout(const Duration(seconds: 6));
    });

    await _safeStep('foregroundOptions', () async {
      await FirebaseMessaging.instance
          .setForegroundNotificationPresentationOptions(
        alert: true,
        badge: true,
        sound: true,
      )
          .timeout(const Duration(seconds: 6));
    });

    await _safeStep('subscribeTopic', () async {
      await FirebaseMessaging.instance
          .subscribeToTopic('engenhariaecia')
          .timeout(const Duration(seconds: 6));
    });

    await _safeStep('getToken', () async {
      final token = await FirebaseMessaging.instance
          .getToken()
          .timeout(const Duration(seconds: 6));
      debugPrint('FCM TOKEN: $token');
    });

    // listeners não devem travar o app, mas podem lançar se o payload vier estranho
    _subOnMessage = FirebaseMessaging.onMessage.listen((message) {
      try {
        debugPrint(
          'FCM FOREGROUND: ${message.notification?.title} - ${message.notification?.body}',
        );
      } catch (_) {}
    });

    _subOnOpened = FirebaseMessaging.onMessageOpenedApp.listen((message) async {
      await _handleMessageTap(message, onTapUrl);
    });

    await _safeStep('getInitialMessage', () async {
      final initial = await FirebaseMessaging.instance
          .getInitialMessage()
          .timeout(const Duration(seconds: 6));
      if (initial != null) {
        await _handleMessageTap(initial, onTapUrl);
      }
    });
  }

  Future<void> _handleMessageTap(RemoteMessage message, OnTapUrl? onTapUrl) async {
    try {
      final raw = message.data['url'];
      final url = raw?.toString().trim();
      if (url == null || url.isEmpty) return;

      await _openUrl(url);
      if (onTapUrl != null) {
        await onTapUrl(url);
      }
    } catch (e) {
      debugPrint('PushService: erro ao tratar tap: $e');
    }
  }

  Future<void> _openUrl(String url) async {
    Uri? uri;
    try {
      uri = Uri.tryParse(url);
    } catch (_) {
      uri = null;
    }
    if (uri == null) return;

    // Evita travar com schemes estranhos/vazios
    if (uri.scheme.isEmpty) return;

    try {
      final ok = await launchUrl(
        uri,
        mode: LaunchMode.externalApplication,
      ).timeout(const Duration(seconds: 6));

      if (!ok) {
        await launchUrl(
          uri,
          mode: LaunchMode.platformDefault,
        ).timeout(const Duration(seconds: 6));
      }
    } catch (e) {
      debugPrint('PushService: não conseguiu abrir URL: $e');
    }
  }

  Future<void> _safeStep(String name, Future<void> Function() fn) async {
    try {
      await fn();
    } catch (e) {
      debugPrint('PushService($name): ignorado -> $e');
    }
  }

  /// Opcional: se em algum momento você quiser desligar listeners (ex.: logout).
  Future<void> dispose() async {
    try {
      await _subOnMessage?.cancel();
      await _subOnOpened?.cancel();
    } catch (_) {}
    _subOnMessage = null;
    _subOnOpened = null;
    _initialized = false;
  }
}
