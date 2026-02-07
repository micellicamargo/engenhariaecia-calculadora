import 'package:flutter/material.dart';
import '../../services/auth_service.dart';
import '../../services/inbox_service.dart';
import 'message_detail_page.dart';
import '../flow_calculator/widgets/header_card.dart';
import '../../app/app.dart';
import 'models/inbox_message.dart';

class InboxPage extends StatefulWidget {
  const InboxPage({super.key});

  @override
  State<InboxPage> createState() => _InboxPageState();
}

class _InboxPageState extends State<InboxPage> {
  final _auth = AuthService();
  late final InboxService _inbox;

  // Aguarda autenticação uma vez, antes de abrir streams que dependem de uid
  late final Future<void> _signInFuture;

  @override
  void initState() {
    super.initState();
    _inbox = InboxService(auth: _auth);
    _signInFuture = _auth.ensureSignedIn();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return FutureBuilder<void>(
      future: _signInFuture,
      builder: (context, snap) {
        if (snap.connectionState != ConnectionState.done) {
          return const Center(child: CircularProgressIndicator());
        }

        // Se quiser, trate erro de login (raro, mas possível)
        if (snap.hasError) {
          return Padding(
            padding: const EdgeInsets.all(16),
            child: Text(
              'Erro ao autenticar: ${snap.error}',
              style: theme.textTheme.bodyMedium?.copyWith(
                color: AppColors.dark.withValues(alpha: 0.85),
              ),
            ),
          );
        }

        return ListView(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
          children: [
            const HeaderCard(),
            const SizedBox(height: 16),
            Text(
              'Mensagens',
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w900,
                color: AppColors.dark,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Aqui ficam avisos, atualizações e mensagens da Engenharia e Cia para você.',
              style: theme.textTheme.bodyMedium?.copyWith(
                color: AppColors.dark.withValues(alpha: 0.75),
              ),
            ),
            const SizedBox(height: 12),

            StreamBuilder<Set<String>>(
              stream: _inbox.streamReadIds(),
              builder: (context, readSnap) {
                final readIds = readSnap.data ?? <String>{};

                return StreamBuilder<List<InboxMessage>>(
                  stream: _inbox.streamActiveMessages(),
                  builder: (context, msgSnap) {
                    if (!msgSnap.hasData) {
                      return const Padding(
                        padding: EdgeInsets.only(top: 18),
                        child: Center(child: CircularProgressIndicator()),
                      );
                    }

                    final msgs = msgSnap.data!;
                    if (msgs.isEmpty) {
                      return Padding(
                        padding: const EdgeInsets.only(top: 12),
                        child: Text(
                          'Nenhuma mensagem por enquanto.',
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: AppColors.dark.withValues(alpha: 0.70),
                          ),
                        ),
                      );
                    }

                    final unread = <InboxMessage>[];
                    final read = <InboxMessage>[];

                    for (final m in msgs) {
                      final isRead = readIds.contains(m.id);
                      if (isRead) {
                        read.add(m);
                      } else {
                        unread.add(m);
                      }
                    }

                    Widget buildMessageTile(InboxMessage m, {required bool isRead}) {
                      final tile = ListTile(
                        leading: Icon(
                          isRead ? Icons.mark_email_read : Icons.mark_email_unread,
                          color: isRead ? AppColors.blue : AppColors.red,
                        ),
                        title: Text(
                          m.title,
                          style: TextStyle(
                            fontWeight: isRead ? FontWeight.w800 : FontWeight.w900,
                            color: AppColors.dark,
                          ),
                        ),
                        subtitle: Text(
                          m.body,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                        trailing: const Icon(Icons.chevron_right),
                        onTap: () async {
                          await _inbox.markAsRead(m.id);

                          if (!context.mounted) return;
                          Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (_) => MessageDetailPage(message: m),
                            ),
                          );
                        },
                      );

                      // Destaque visual para NÃO LIDA (borda à esquerda)
                      if (!isRead) {
                        return Card(
                          elevation: 0,
                          margin: const EdgeInsets.only(bottom: 10),
                          child: Container(
                            decoration: const BoxDecoration(
                              border: Border(
                                left: BorderSide(color: AppColors.red, width: 4),
                              ),
                            ),
                            child: tile,
                          ),
                        );
                      }

                      return Card(
                        elevation: 0,
                        margin: const EdgeInsets.only(bottom: 10),
                        child: tile,
                      );
                    }

                    Widget buildSectionTitle(String title, int count) {
                      return Padding(
                        padding: const EdgeInsets.only(top: 6, bottom: 8),
                        child: Row(
                          children: [
                            Text(
                              title,
                              style: theme.textTheme.titleMedium?.copyWith(
                                fontWeight: FontWeight.w900,
                                color: AppColors.dark,
                              ),
                            ),
                            const SizedBox(width: 8),
                            if (count > 0)
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                                decoration: BoxDecoration(
                                  color: AppColors.dark.withValues(alpha: 0.08),
                                  borderRadius: BorderRadius.circular(999),
                                ),
                                child: Text(
                                  '$count',
                                  style: theme.textTheme.labelMedium?.copyWith(
                                    fontWeight: FontWeight.w900,
                                    color: AppColors.dark,
                                  ),
                                ),
                              ),
                          ],
                        ),
                      );
                    }

                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        buildSectionTitle('Não lidas', unread.length),
                        if (unread.isEmpty)
                          Padding(
                            padding: const EdgeInsets.only(bottom: 10),
                            child: Text(
                              'Você está em dia 🙂',
                              style: theme.textTheme.bodyMedium?.copyWith(
                                color: AppColors.dark.withValues(alpha: 0.70),
                              ),
                            ),
                          )
                        else
                          ...unread.map((m) => buildMessageTile(m, isRead: false)),

                        const SizedBox(height: 6),
                        Divider(color: AppColors.dark.withValues(alpha: 0.10)),
                        const SizedBox(height: 6),

                        buildSectionTitle('Lidas', read.length),
                        if (read.isEmpty)
                          Text(
                            'Nenhuma mensagem lida ainda.',
                            style: theme.textTheme.bodyMedium?.copyWith(
                              color: AppColors.dark.withValues(alpha: 0.70),
                            ),
                          )
                        else
                          ...read.map((m) => buildMessageTile(m, isRead: true)),
                      ],
                    );
                  },
                );
              },
            ),
          ],
        );
      },
    );
  }
}
