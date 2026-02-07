import 'package:flutter_local_notifications/flutter_local_notifications.dart';

class InboxBadgeService {
  static const _channelId = 'inbox_channel';
  static const _channelName = 'Mensagens';
  static const _channelDesc = 'Avisos de mensagens não lidas';

  static const int _notifId = 9001;

  final FlutterLocalNotificationsPlugin _plugin = FlutterLocalNotificationsPlugin();

  Future<void> init() async {
    const androidInit = AndroidInitializationSettings('@mipmap/ic_launcher');
    const initSettings = InitializationSettings(android: androidInit);
    await _plugin.initialize(initSettings);

    const channel = AndroidNotificationChannel(
      _channelId,
      _channelName,
      description: _channelDesc,
      importance: Importance.low,
    );

    await _plugin
        .resolvePlatformSpecificImplementation<AndroidFlutterLocalNotificationsPlugin>()
        ?.createNotificationChannel(channel);
  }

  Future<void> updateUnreadDot(int unread) async {
    // Se não tem não-lidas -> remove a notificação (some o dot)
    if (unread <= 0) {
      await _plugin.cancel(_notifId);
      return;
    }

    // Se tem não-lidas -> mantém 1 notificação “silenciosa” (gera o dot)
    const androidDetails = AndroidNotificationDetails(
      _channelId,
      _channelName,
      channelDescription: _channelDesc,
      importance: Importance.low,
      priority: Priority.low,
      playSound: false,
      enableVibration: false,
      ongoing: false,
      showWhen: false,
    );

    await _plugin.show(
      _notifId,
      'Engenharia & Cia',
      'Você tem mensagens não lidas.',
      const NotificationDetails(android: androidDetails),
    );
  }
}
