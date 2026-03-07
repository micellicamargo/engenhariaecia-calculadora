import 'package:flutter/material.dart';
import 'package:calculadora_vazao/app/app.dart';
import 'package:calculadora_vazao/services/pdf_service.dart';
import 'package:intl/intl.dart';

class ResultsCardKs extends StatelessWidget {
  final ThemeData theme;

  final double? vMps;
  final double? sumK;
  final double? hLoc;
  final double? dpPa;
  final double? dpBar;

  final String? vazaoTexto;
  final String? unVazao;
  final String? diametroTexto;
  final String? unDiametro;
  final String? rhoTexto;
  final String? unRho;

  final String? qtdCotovelo45Texto;
  final String? qtdCotovelo90Texto;
  final String? qtdCurva45Texto;
  final String? qtdCurva90Texto;
  final String? qtdEntradaTexto;
  final String? qtdSaidaTexto;
  final String? qtdValvulaGavetaTexto;
  final String? qtdValvulaGloboTexto;
  final String? qtdValvulaPeTexto;
  final String? qtdValvulaRetencaoTexto;

  const ResultsCardKs({
    super.key,
    required this.theme,
    required this.vMps,
    required this.sumK,
    required this.hLoc,
    required this.dpPa,
    required this.dpBar,

    this.vazaoTexto,
    this.unVazao,
    this.diametroTexto,
    this.unDiametro,
    this.rhoTexto,
    this.unRho,

    this.qtdCotovelo45Texto,
    this.qtdCotovelo90Texto,
    this.qtdCurva45Texto,
    this.qtdCurva90Texto,
    this.qtdEntradaTexto,
    this.qtdSaidaTexto,
    this.qtdValvulaGavetaTexto,
    this.qtdValvulaGloboTexto,
    this.qtdValvulaPeTexto,
    this.qtdValvulaRetencaoTexto,
  });

  String _fmt(double? v, {int dec = 3}) {
    if (v == null) return '--';

    final f = NumberFormat.decimalPattern('pt_BR')
      ..minimumFractionDigits = dec
      ..maximumFractionDigits = dec;
    return f.format(v);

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
              _row('Velocidade v', '${_fmt(vMps, dec: 2)} [m/s]'),
              _row('ΣK', _fmt(sumK, dec: 3)),
              _row('Perda localizada hL', '${_fmt(hLoc, dec: 2)} [m]'),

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
                _row('ΔP', '${_fmt(dpPa, dec: 0)} [Pa]'),
                _row('ΔP', '${_fmt(dpBar, dec: 2)} [bar]'),
              ],
            ],

            // ✅ AGORA SIM — PDF dentro do Column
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
                  PdfService.generateAndShare(
                    titulo: "Perda de Carga Localizada (Ks)",
                    entradas: {
                      "Vazão": "${vazaoTexto ?? '--'} [${unVazao ?? ''}]",
                      "Diâmetro": "${diametroTexto ?? '--'} [${unDiametro ?? ''}]",
                      if (rhoTexto != null)
                        "Massa específica": "$rhoTexto [${unRho ?? ''}]",

                      "Cotovelo 45°": qtdCotovelo45Texto ?? "0",
                      "Cotovelo 90°": qtdCotovelo90Texto ?? "0",
                      "Curva 45°": qtdCurva45Texto ?? "0",
                      "Curva 90°": qtdCurva90Texto ?? "0",
                      "Entrada": qtdEntradaTexto ?? "0",
                      "Saída": qtdSaidaTexto ?? "0",
                      "Válvula gaveta": qtdValvulaGavetaTexto ?? "0",
                      "Válvula globo": qtdValvulaGloboTexto ?? "0",
                      "Válvula pé": qtdValvulaPeTexto ?? "0",
                      "Válvula retenção": qtdValvulaRetencaoTexto ?? "0",
                    },
                    resultados: {
                      "Velocidade": "${_fmt(vMps, dec: 2)} [m/s]",
                      "Somatório de Ks": _fmt(sumK, dec: 3),
                      "Perda localizada": "${_fmt(hLoc, dec: 2)} [m]",
                      if (dpPa != null)
                        "Diferencial de pressão (delta P) [Pa]": _fmt(dpPa, dec: 0),
                      if (dpBar != null)
                        "Diferencial de pressão (delta P) [bar]": _fmt(dpBar, dec: 2),
                    },
                  );
                },
              ),
            ),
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
