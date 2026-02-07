import 'package:cloud_firestore/cloud_firestore.dart';

class InboxMessage {
  InboxMessage({
    required this.id,
    required this.title,
    required this.body,
    this.url,
    this.route,
    this.publishedAt,
    this.expiresAt,
    required this.isActive,
  });

  final String id;
  final String title;
  final String body;

  final String? url;     // abre link
  final String? route;   // futuro: navegação interna
  final DateTime? publishedAt;
  final DateTime? expiresAt;

  final bool isActive;

  static InboxMessage fromDoc(DocumentSnapshot<Map<String, dynamic>> doc) {
    final data = doc.data() ?? {};

    DateTime? _dt(dynamic v) {
      if (v == null) return null;
      if (v is Timestamp) return v.toDate();
      return null;
    }

    return InboxMessage(
      id: doc.id,
      title: (data['title'] ?? '').toString(),
      body: (data['body'] ?? '').toString(),
      url: data['url']?.toString(),
      route: data['route']?.toString(),
      publishedAt: _dt(data['publishedAt']),
      expiresAt: _dt(data['expiresAt']),
      isActive: (data['isActive'] ?? false) == true,
    );
  }
}
