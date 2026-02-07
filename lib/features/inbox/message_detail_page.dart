import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../app/app.dart';
import 'models/inbox_message.dart';

class MessageDetailPage extends StatelessWidget {
  const MessageDetailPage({super.key, required this.message});

  final InboxMessage message;

  Future<void> _openUrl(String url) async {
    final uri = Uri.parse(url);
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      await launchUrl(uri, mode: LaunchMode.platformDefault);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Mensagem')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(
            message.title,
            style: theme.textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.w900,
              color: AppColors.dark,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            message.body,
            style: theme.textTheme.bodyLarge?.copyWith(
              color: AppColors.dark.withValues(alpha: 0.90),
              height: 1.35,
            ),
          ),
          const SizedBox(height: 18),
          if (message.url != null && message.url!.trim().isNotEmpty)
            FilledButton.icon(
              onPressed: () => _openUrl(message.url!.trim()),
              icon: const Icon(Icons.open_in_new),
              label: const Text('Abrir link'),
              style: FilledButton.styleFrom(
                backgroundColor: AppColors.blue,
                foregroundColor: Colors.white,
              ),
            ),
        ],
      ),
    );
  }
}
