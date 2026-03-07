import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:calculadora_vazao/app/app.dart';
import 'package:calculadora_vazao/services/pdf_service.dart';

class ResultsCardPressao extends StatelessWidget {
  const ResultsCardPressao({
    super.key,
    required this.theme,
    required this.p_pa,
    this.pressaoTexto,
    this.unidadePressao,
  });

  final ThemeData theme;
  final double? p_pa;
  final String? pressaoTexto;
  final String? unidadePressao;

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0,
      color: AppColors.dark,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: p_pa == null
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
              'Preencha a Pressão e toque em “Calcular”.',
              style: theme.textTheme.bodyMedium?.copyWith(
                color: AppColors.light.withValues(alpha: 0.85),
              ),
            ),
          ],
        )
            : _ResultsBlockPressao(
          p_pa: p_pa!,
          theme: theme,
          pressaoTexto: pressaoTexto,
          unidadePressao: unidadePressao,
        ),
      ),
    );
  }
}

class _ResultsBlockPressao extends StatelessWidget {
  const _ResultsBlockPressao({
    required this.p_pa,
    required this.theme,
    this.pressaoTexto,
    this.unidadePressao,
  });

  final double p_pa;
  final ThemeData theme;
  final String? pressaoTexto;
  final String? unidadePressao;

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

  Map<String, double> _pressureUnits(double pa) {
    const paPerBar = 100000.0;
    const paPerKpa = 1000.0;
    const paPerMpa = 1000000.0;
    const paPerPsi = 6894.757293168;  // 1 psi
    const paPerMmHg = 133.322387415;  // 1 mmHg
    const paPerInHg = 3386.389;       // 1 inHg (aprox)
    // mca: p = rho*g*h (água 4°C ~ 1000 kg/m³, g=9,80665)
    const paPerMca = 9806.65;

    return {
      'Pa': pa,
      'kPa': pa / paPerKpa,
      'MPa': pa / paPerMpa,
      'bar (~ kgf/cm²)': pa / paPerBar,
      'psi': pa / paPerPsi,
      'mmHg': pa / paPerMmHg,
      'inHg': pa / paPerInHg,
      'mca': pa / paPerMca,
    };
  }

  @override
  Widget build(BuildContext context) {
    final map = _pressureUnits(p_pa);

    int decimalsFor(String unit) {
      if (unit.startsWith('bar')) return 1; // bar (≈ kgf/cm²)
      if (unit == 'Pa') return 0;
      if (unit == 'kPa') return 1;
      if (unit == 'MPa') return 2;
      if (unit == 'psi') return 1;
      if (unit == 'mmHg') return 0;
      if (unit == 'mca') return 1;
      if (unit == 'inHg') return 2;
      return 2; // psi, mmHg, inHg, mca
    }

    return Column(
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
                'Pressão (conversões)',
                style: theme.textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.w900,
                  color: AppColors.dark,
                ),
              ),
              const SizedBox(height: 10),
              ...map.entries.map((e) {
                final dec = decimalsFor(e.key);
                return Padding(
                  padding: const EdgeInsets.only(bottom: 6),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          e.key,
                          style: theme.textTheme.bodyMedium?.copyWith(color: AppColors.dark),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Text(
                        _fmt(e.value, dec),
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: AppColors.dark,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                    ],
                  ),
                );
              }),
            ],
          ),
        ),

        const SizedBox(height: 20),

        Text(
          "Compartilhe ou salve este cálculo em PDF",
          style: theme.textTheme.bodySmall?.copyWith(
            color: AppColors.light.withValues(alpha: 0.75),
          ),
        ),

        const SizedBox(height: 8),

        SizedBox(
          width: double.infinity,
          child: ElevatedButton.icon(
            icon: const Icon(Icons.picture_as_pdf),
            label: const Text("Salvar resultado"),
            onPressed: () {
              final resultadosPdf = <String, String>{};

              for (final e in map.entries) {
                final dec = decimalsFor(e.key);
                resultadosPdf["Pressão [${e.key}]"] = _fmt(e.value, dec);
              }

              PdfService.generateAndShare(
                titulo: "Cálculo de Pressão",
                entradas: {
                  "Pressão informada": "${pressaoTexto ?? '--'} [${unidadePressao ?? ''}]",
                },
                resultados: resultadosPdf,
              );
            },
          ),
        ),
      ],
    );
  }
}
