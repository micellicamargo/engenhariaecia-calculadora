import 'dart:math';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:calculadora_vazao/app/app.dart';
import 'package:calculadora_vazao/services/pdf_service.dart';

class ResultsCardVazaoDiametro extends StatelessWidget {
  const ResultsCardVazaoDiametro({
    super.key,
    required this.theme,
    required this.qM3s,
    this.volumeTexto,
    this.tempoTexto,
    this.unidadeVolume,
    this.unidadeTempo,
  });

  final ThemeData theme;
  final double? qM3s;

  final String? volumeTexto;
  final String? tempoTexto;
  final String? unidadeVolume;
  final String? unidadeTempo;

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0,
      color: AppColors.dark,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: qM3s == null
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
              'Preencha Volume e Tempo e toque em “Calcular”.',
              style: theme.textTheme.bodyMedium?.copyWith(
                color: AppColors.light.withValues(alpha: 0.85),
              ),
            ),
          ],
        )
            : _ResultsBlock(  qM3s: qM3s!,
            theme: theme,
            volumeTexto: volumeTexto,
            tempoTexto: tempoTexto,
            unidadeVolume: unidadeVolume,
            unidadeTempo: unidadeTempo,),
      ),
    );
  }
}

// class _ResultsBlock extends StatelessWidget {
//   const _ResultsBlock({required this.qM3s, required this.theme});
class _ResultsBlock extends StatelessWidget {
  const _ResultsBlock({
    required this.qM3s,
    required this.theme,
    this.volumeTexto,
    this.tempoTexto,
    this.unidadeVolume,
    this.unidadeTempo,
  });

  final double qM3s;
  final ThemeData theme;

  final String? volumeTexto;
  final String? tempoTexto;
  final String? unidadeVolume;
  final String? unidadeTempo;

  String _fmt(double v, int dec) {
    final f = NumberFormat.decimalPattern('pt_BR')
      ..minimumFractionDigits = dec
      ..maximumFractionDigits = dec;
    return f.format(v);
  }

  Map<String, double> _flowUnits(double q) {
    final qM3h = q * 3600.0;
    final qM3min = q * 60.0;
    final qLs = q * 1000.0;
    final qLmin = qLs * 60.0;
    final qLh = qLs * 3600.0;
    final gpm = q * 264.172052 * 60.0;

    return {
      'm³/s': q,
      'm³/h': qM3h,
      'm³/min': qM3min,
      'L/s': qLs,
      'L/min': qLmin,
      'L/h': qLh,
      'gpm (US)': gpm,
    };
  }

  ({double dMinM, double dMaxM}) _diameterRange(double q) {
    final dMax = sqrt((4.0 * q) / (pi * 1.0)); // v=1
    final dMin = sqrt((4.0 * q) / (pi * 3.0)); // v=3
    return (dMinM: dMin, dMaxM: dMax);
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
    final flows = _flowUnits(qM3s);
    final diam = _diameterRange(qM3s);

    final dMinMm = diam.dMinM * 1000.0;
    final dMaxMm = diam.dMaxM * 1000.0;

    final dMinIn = diam.dMinM / 0.0254;
    final dMaxIn = diam.dMaxM / 0.0254;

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
                'Vazão (a partir de Volume/Tempo)',
                style: theme.textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.w900,
                  color: AppColors.dark,
                ),
              ),
              const SizedBox(height: 10),
              ...flows.entries.map((e) {
                final dec = (e.key == 'm³/s') ? 6 : 3;
                return Padding(
                  padding: const EdgeInsets.only(bottom: 6),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(e.key, style: theme.textTheme.bodyMedium?.copyWith(color: AppColors.dark)),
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
        const SizedBox(height: 14),
        Container(
          padding: const EdgeInsets.all(14),
          decoration: _box(),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Diâmetros recomendados (velocidade média 1 a 3 m/s)',
                style: theme.textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.w900,
                  color: AppColors.dark,
                ),
              ),
              const SizedBox(height: 10),
              Text('• Diâmetro mínimo (v = 3 m/s)', style: theme.textTheme.bodyMedium?.copyWith(color: AppColors.dark)),
              Text(
                '${_fmt(dMinMm, 1)} [mm] |  ${_fmt(dMinIn, 2)} [pol]',
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w900,
                  color: AppColors.blue,
                ),
              ),
              const SizedBox(height: 10),
              Text('• Diâmetro máximo (v = 1 m/s)', style: theme.textTheme.bodyMedium?.copyWith(color: AppColors.dark)),
              Text(
                '${_fmt(dMaxMm, 1)} [mm]  |  ${_fmt(dMaxIn, 2)} [pol]',
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w900,
                  color: AppColors.blue,
                ),
              ),
            ],
          ),
        ),
        // ✅ AQUI ENTRA O BLOCO DO BOTÃO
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

              final entradasPdf = {
                "Volume informado": "$volumeTexto $unidadeVolume",
                "Tempo informado": "$tempoTexto $unidadeTempo",
              };

              final resultadosPdf = {
                "m³/s": _fmt(flows['m³/s']!, 6),
                "m³/h": _fmt(flows['m³/h']!, 3),
                "m³/min": _fmt(flows['m³/min']!, 3),
                "L/s": _fmt(flows['L/s']!, 3),
                "L/min": _fmt(flows['L/min']!, 3),
                "L/h": _fmt(flows['L/h']!, 3),
                "gpm (US)": _fmt(flows['gpm (US)']!, 3),
                "Diâmetro mínimo (v = 3 m/s)":
                "${_fmt(dMinMm, 1)} [mm] | ${_fmt(dMinIn, 2)} [pol]",
                "Diâmetro máximo (v = 1 m/s)":
                "${_fmt(dMaxMm, 1)} [mm] | ${_fmt(dMaxIn, 2)} [pol]",
              };

              PdfService.generateAndShare(
                titulo: "Cálculo de Vazão e Diâmetro",
                entradas: entradasPdf,
                resultados: resultadosPdf,
              );

            },
          ),
        ),
      ],
    );
  }
}
