import 'package:flutter/material.dart';
import 'package:calculadora_vazao/app/app.dart';

class ResultsCardKs extends StatelessWidget {
  final ThemeData theme;

  final double? vMps;
  final double? sumK;
  final double? hLoc;
  final double? dpPa;
  final double? dpBar;

  const ResultsCardKs({
    super.key,
    required this.theme,
    required this.vMps,
    required this.sumK,
    required this.hLoc,
    required this.dpPa,
    required this.dpBar,
  });

  String _fmt(double? v, {int dec = 1}) {
    if (v == null) return '--';
    return v.toStringAsFixed(dec).replaceAll('.', ',');
  }


  @override
  Widget build(BuildContext context) {
    final hasAny =
        vMps != null || sumK != null || hLoc != null || dpPa != null || dpBar != null;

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

            if (!hasAny) ...[
              Text(
                'Preencha os dados e clique em Calcular.',
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: AppColors.light.withValues(alpha: 0.85),
                  fontWeight: FontWeight.w600,
                ),
              ),
            ] else ...[
              _row('Velocidade v', '${_fmt(vMps, dec: 2)} m/s'),
              _row('ΣK', _fmt(sumK, dec: 3)),
              _row('Perda localizada hL', '${_fmt(hLoc, dec: 2)} m'),

              const SizedBox(height: 8),
              Divider(color: AppColors.light.withValues(alpha: 0.18)),
              const SizedBox(height: 8),

              if (dpPa == null || dpBar == null)
                Text(
                  'ΔP não calculado (informe ρ para obter pressão.).',
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: AppColors.light.withValues(alpha: 0.70),
                    fontWeight: FontWeight.w600,
                  ),
                )
              else ...[
                _row('ΔP', '${_fmt(dpPa, dec: 2)} Pa'),
                _row('ΔP', '${_fmt(dpBar, dec: 6)} bar'),
              ],
            ],
          ],
        ),
      ),
    );
  }

  Widget _row(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Expanded(
            child: Text(
              label,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: AppColors.light.withValues(alpha: 0.85),
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          Text(
            value,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: AppColors.light,
              fontWeight: FontWeight.w800,
            ),
          ),
        ],
      ),
    );
  }
}
