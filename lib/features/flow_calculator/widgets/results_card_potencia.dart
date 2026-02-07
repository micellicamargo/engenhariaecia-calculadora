import 'package:flutter/material.dart';
import 'package:calculadora_vazao/app/app.dart';

class ResultsCardPotencia extends StatelessWidget {
  const ResultsCardPotencia({
    super.key,
    required this.theme,
    required this.phW,
    required this.phKw,
    required this.phCv,
    required this.peixoW,
    required this.peixoKw,
    required this.peixoCv,
  });

  final ThemeData theme;

  final double? phW;
  final double? phKw;
  final double? phCv;

  final double? peixoW;
  final double? peixoKw;
  final double? peixoCv;

  String _fmt(double? v, {int dec = 3}) {
    if (v == null) return '—';
    // padrão simples e consistente, sem intl
    return v.toStringAsFixed(dec).replaceAll('.', ',');
  }

  Widget _linha({
    required String label,
    required String value,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Expanded(
            child: Text(
              label,
              style: const TextStyle(
                color: AppColors.light,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          Text(
            value,
            style: const TextStyle(
              color: AppColors.cyan,
              fontWeight: FontWeight.w900,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final temResultado = phW != null;

    return Card(
      elevation: 0,
      color: AppColors.dark,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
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

            if (!temResultado)
              Text(
                'Preencha os dados e toque em “Calcular”.',
                style: TextStyle(
                  color: AppColors.light.withValues(alpha: 0.75),
                  fontWeight: FontWeight.w600,
                ),
              )
            else ...[
              // ===== Potência hidráulica =====
              Text(
                'Potência hidráulica',
                style: TextStyle(
                  color: AppColors.light.withValues(alpha: 0.90),
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 6),
              _linha(label: 'Ph (W)', value: _fmt(phW, dec: 2)),
              _linha(label: 'Ph (kW)', value: _fmt(phKw, dec: 3)),
              _linha(label: 'Ph (CV)', value: _fmt(phCv, dec: 3)),

              const SizedBox(height: 12),

              // ===== Potência no eixo (se houver η) =====
              Text(
                'Potência de eixo (se informado η)',
                style: TextStyle(
                  color: AppColors.light.withValues(alpha: 0.90),
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 6),
              _linha(label: 'Peixo (W)', value: _fmt(peixoW, dec: 2)),
              _linha(label: 'Peixo (kW)', value: _fmt(peixoKw, dec: 3)),
              _linha(label: 'Peixo (CV)', value: _fmt(peixoCv, dec: 3)),
            ],
          ],
        ),
      ),
    );
  }
}
