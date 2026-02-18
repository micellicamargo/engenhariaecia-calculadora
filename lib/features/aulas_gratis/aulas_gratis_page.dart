import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import 'package:calculadora_vazao/app/app.dart';
import '../flow_calculator/widgets/header_card.dart'; // ajuste o path se necessário

class AulasGratisPage extends StatelessWidget {
  const AulasGratisPage({super.key});

  Future<void> _abrirUrl(BuildContext context, String url) async {
    final uri = Uri.parse(url);

    final ok = await launchUrl(
      uri,
      mode: LaunchMode.externalApplication,
    );

    if (!ok && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Não foi possível abrir o link.')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    // ✅ playlists
    const playlists = [
      (
      'Pós-Graduação Lato Sensu da Engenharia & Cia',
      'Conheça a Especialização em Engenharia de Movimentação de Fluidos e equipamentos Industriais [com investimento]',
      'https://www.engenhariaecia.com/pos',
      ),
      (
      'Cursos Online Especificação de Bombas',
      'Aprenda a dimensionar e selecionar a bomba adequada para a sua instalação [com investimento]',
      'https://www.engenhariaecia.com/bomba',
      ),
      (
      'Dicas de Engenharia',
      'Vídeos diversos sobre temas de engenharia [grátis].',
      'https://www.youtube.com/playlist?list=PLo6rjdP2nbcjXV-bWZw4viAftRnaoh74A',
      ),
      (
      'Bombas Industriais',
      'Vídeos diversos relacionados às bombas industriais [grátis].',
      'https://www.youtube.com/watch?v=3B3xe1Ms8-8&list=PLAhxD08M_yp0zW47N08P3MVxECmYz9RQv',
      ),
      (
      'Lives da Engenharia & Cia',
      'Playlist com aulas ao vivo e temas práticos [grátis].',
      'https://www.youtube.com/playlist?list=PLo6rjdP2nbcg8gW7vXw1uJR9nKnwwTxD-',
      ),
      (
      'Livros e Ebooks da Engenharia & Cia',
      'Confira nossos livros e ebooks disponíveis [com investimento].',
      'https://www.engenhariaecia.com/livros',
      ),
      (
      'Mecânica dos Fluidos',
      'Aulas sobre temas da mecânica dos fluidos, direcionados para alunos de faculdade [grátis].',
      'https://www.youtube.com/playlist?list=PLo6rjdP2nbch6K99XPWeVif9rjsVL3EfY',
      ),


    ];

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 32),
      children: [
        const HeaderCard(),
        const SizedBox(height: 16),

        Text(
          'Cursos Online | Aulas Gratuitas',
          style: theme.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.w900,
          ),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 12),

        ListView.separated(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: playlists.length,
          separatorBuilder: (_, __) => const SizedBox(height: 12),
          itemBuilder: (context, i) {
            final item = playlists[i];

            return Card(
              elevation: 0,
              color: AppColors.dark,
              child: ListTile(
                leading: const Icon(Icons.play_circle_fill, color: AppColors.cyan),
                title: Text(
                  item.$1,
                  style: const TextStyle(
                    color: AppColors.light,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                subtitle: Text(
                  item.$2,
                  style: TextStyle(
                    color: AppColors.light.withOpacity(0.75),
                    fontWeight: FontWeight.w600,
                  ),
                ),
                trailing: const Icon(Icons.open_in_new, color: AppColors.light),
                onTap: () => _abrirUrl(context, item.$3),
              ),
            );
          },
        ),
      ],
    );
  }
}
