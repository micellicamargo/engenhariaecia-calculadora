import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../app/app.dart';

class HeaderCard extends StatelessWidget {
  const HeaderCard({super.key});

  Future<void> _openUrl(String url) async {
    final uri = Uri.parse(url);
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      await launchUrl(uri, mode: LaunchMode.platformDefault);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      elevation: 0,
      color: AppColors.dark,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
        child: Column(
          children: [
            SizedBox(
              height: 72,
              child: Image.asset(
                'assets/logo.png',
                fit: BoxFit.contain,
                errorBuilder: (_, __, ___) => CircleAvatar(
                  radius: 30,
                  backgroundColor: AppColors.light,
                  child: Text(
                    'EC',
                    style: theme.textTheme.titleMedium?.copyWith(
                      color: AppColors.dark,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 12),
            Text(
              'ENGENHARIA & CIA',
              textAlign: TextAlign.center,
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w900,
                color: AppColors.red,
                letterSpacing: 1,
              ),
            ),
            // // const SizedBox(height: 8),
            // // Text(
            // //   'Engenharia que conecta teoria à prática industrial.',
            // //   textAlign: TextAlign.center,
            // //   style: theme.textTheme.bodyMedium?.copyWith(
            // //     color: AppColors.yellow,
            // //     fontWeight: FontWeight.w700,
            // //   ),
            // ),
            const SizedBox(height: 8),
            Wrap(
              alignment: WrapAlignment.center,
              spacing: 10,
              runSpacing: 6,
              children: [
                _LinkText(label: 'CURSOS', url: 'https://www.engenhariaecia.com/cursos', onTap: _openUrl),
                const Text('|', style: TextStyle(color: Colors.white70)),
                _LinkText(label: 'PÓS-GRADUAÇÃO', url: 'https://www.engenhariaecia.com/pos', onTap: _openUrl),
                const Text('|', style: TextStyle(color: Colors.white70)),
                _LinkText(label: 'SOFTWARES', url: 'https://www.engenhariaecia.com/softwares', onTap: _openUrl),
              ],
            ),
            const SizedBox(height: 10),
            Wrap(
              alignment: WrapAlignment.center,
              spacing: 10,
              runSpacing: 6,
              children: [
                _LinkText(label: 'TREINAMENTOS', url: 'https://www.engenhariaecia.com/treinamentos', onTap: _openUrl),
                const Text('|', style: TextStyle(color: Colors.white70)),
                _LinkText(label: 'WHATS APP', url: 'https://wa.me/5511956967808?text=Ol%C3%A1,%20sou%20do%20app%20Engenharia%20%26%20Cia', onTap: _openUrl),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _LinkText extends StatelessWidget {
  const _LinkText({required this.label, required this.url, required this.onTap});

  final String label;
  final String url;
  final Future<void> Function(String) onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => onTap(url),
      child: Text(
        label,
        style: const TextStyle(
          color: AppColors.cyan,
          fontWeight: FontWeight.w800,
          decoration: TextDecoration.underline,
        ),
      ),
    );
  }
}
