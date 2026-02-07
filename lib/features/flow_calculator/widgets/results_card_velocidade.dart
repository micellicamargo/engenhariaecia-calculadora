import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:calculadora_vazao/app/app.dart';

class ResultsCardVelocidade extends StatelessWidget {
  const ResultsCardVelocidade({super.key, required this.theme, required this.vMps});

  final ThemeData theme;
  final double? vMps;

  String _fmt(double v, int dec) {
    final f = NumberFormat.decimalPattern('pt_BR')
      ..minimumFractionDigits = dec
      ..maximumFractionDigits = dec;
    return f.format(v);
  }

  BoxDecoration _box() {
    return BoxDecoration(
      color: AppColors.light,
      borderRadius: BorderRadius.circular(16),
      border: Border.all(color: AppColors.dark.withValues(alpha: 0.15)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0,
      color: AppColors.dark,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: vMps == null
            ? Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'Resultados',
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w900,
                color: AppColors.light,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              'Preencha Vazão e Diâmetro e toque em “Calcular”.',
              style: theme.textTheme.bodyMedium?.copyWith(
                color: AppColors.light.withValues(alpha: 0.85),
              ),
            ),
          ],
        )
            : Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'Resultados',
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w900,
                color: AppColors.light,
              ),
            ),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(14),
              decoration: _box(),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Velocidade média',
                    style: theme.textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w900,
                      color: AppColors.dark,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    '${_fmt(vMps!, 3)} m/s',
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w900,
                      color: AppColors.blue,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    '[${_fmt(vMps! * 3.28084, 3)} ft/s]',
                    style: theme.textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w800,
                      color: AppColors.dark.withValues(alpha: 0.85),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
