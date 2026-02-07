import 'dart:async';
import 'package:cloud_firestore/cloud_firestore.dart';

import 'package:calculadora_vazao/services/auth_service.dart';
import 'package:calculadora_vazao/features/inbox/models/inbox_message.dart';

class InboxService {
  InboxService({required this.auth});

  final AuthService auth;
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  CollectionReference<Map<String, dynamic>> get _messages =>
      _db.collection('inbox_messages');

  CollectionReference<Map<String, dynamic>> _readsCol(String uid) =>
      _db.collection('users').doc(uid).collection('inbox_reads');

  Stream<List<InboxMessage>> streamActiveMessages() {
    return _messages
        .where('isActive', isEqualTo: true)
        .orderBy('publishedAt', descending: true)
        .snapshots()
        .map((snap) {
      final now = DateTime.now();
      final list = snap.docs.map((d) => InboxMessage.fromDoc(d)).toList();

      // janela publish/expires
      return list.where((m) {
        final pubOk = m.publishedAt == null || !m.publishedAt!.isAfter(now);
        final expOk = m.expiresAt == null || m.expiresAt!.isAfter(now);
        return pubOk && expOk;
      }).toList();
    });
  }

  Stream<Set<String>> streamReadIds() {
    // Garante usuário (anônimo) antes de acessar uid
    return Stream.fromFuture(auth.ensureSignedIn()).asyncExpand((_) {
      final uid = auth.uid;
      if (uid == null) return const Stream.empty();

      return _readsCol(uid).snapshots().map((snap) {
        return snap.docs.map((d) => d.id).toSet();
      });
    });
  }

  Future<void> markAsRead(String messageId) async {
    await auth.ensureSignedIn();
    final uid = auth.uid;
    if (uid == null) return;

    await _readsCol(uid).doc(messageId).set({
      'readAt': FieldValue.serverTimestamp(),
    }, SetOptions(merge: true));
  }

  /// ✅ Contagem de NÃO LIDAS (para badge no ícone da Inbox)
  Stream<int> streamUnreadCount() {
    final controller = StreamController<int>();
    StreamSubscription? subMsgs;
    StreamSubscription? subReads;

    List<InboxMessage>? latestMsgs;
    Set<String>? latestReadIds;

    void emitIfReady() {
      if (latestMsgs == null || latestReadIds == null) return;
      final count = latestMsgs!
          .where((m) => !latestReadIds!.contains(m.id))
          .length;
      controller.add(count);
    }

    subMsgs = streamActiveMessages().listen((msgs) {
      latestMsgs = msgs;
      emitIfReady();
    }, onError: controller.addError);

    subReads = streamReadIds().listen((ids) {
      latestReadIds = ids;
      emitIfReady();
    }, onError: controller.addError);

    controller.onCancel = () async {
      await subMsgs?.cancel();
      await subReads?.cancel();
      await controller.close();
    };

    return controller.stream;
  }
}
