import 'package:flutter/material.dart';
import 'package:calculadora_vazao/app/app.dart';

class ResultsCardNpsh extends StatelessWidget {
  final ThemeData theme;
  final double? npshDisponivelM;

  const ResultsCardNpsh({
    super.key,
    required this.theme,
    required this.npshDisponivelM,
  });

  String _fmt(double? v, {int dec = 1}) {
    if (v == null) return '--';
    return v.toStringAsFixed(dec).replaceAll('.', ',');
  }


  @override
  Widget build(BuildContext context) {
    final has = npshDisponivelM != null;

    return Card(
      elevation: 0,
      color: AppColors.dark,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Resultados',
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w900,
                color: AppColors.light,
              ),
            ),
            const SizedBox(height: 12),

            if (!has)
              Text(
                'Preencha os dados e clique em Calcular.',
                style: theme.textTheme.bodyMedium?.copyWith(color: AppColors.light),
              )
            else
              Row(
                children: [
                  Expanded(
                    child: Text(
                      'NPSH disponível',
                      style: theme.textTheme.bodyMedium?.copyWith(color: AppColors.light),
                    ),
                  ),
                  Text(
                    '${_fmt(npshDisponivelM, dec: 1)} m',
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: AppColors.light,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ],
              ),
          ],
        ),
      ),
    );
  }
}
