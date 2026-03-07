import 'package:flutter/material.dart';
import 'package:calculadora_vazao/app/app.dart';
import 'package:calculadora_vazao/services/pdf_service.dart';

class ResultsCardNpsh extends StatelessWidget {
  final ThemeData theme;
  final double? npshDisponivelM;
  final String? p1Texto;
  final String? unP1;
  final String? pvTexto;
  final String? unPv;
  final String? rhoTexto;
  final String? unRho;
  final String? hsucTexto;
  final String? hfTexto;

  const ResultsCardNpsh({
    super.key,
    required this.theme,
    required this.npshDisponivelM,
    this.p1Texto,
    this.unP1,
    this.pvTexto,
    this.unPv,
    this.rhoTexto,
    this.unRho,
    this.hsucTexto,
    this.hfTexto,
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
                onPressed: (npshDisponivelM == null)
                    ? null
                    : () {
                  PdfService.generateAndShare(
                    titulo: "NPSH Disponível",
                    entradas: {
                      "Pressão absoluta na sucção (P1)":
                      "${p1Texto ?? '--'} [${unP1 ?? ''}]",
                      "Pressão de vapor (Pv)":
                      "${pvTexto ?? '--'} [${unPv ?? ''}]",
                      "Massa específica (rô)":
                      "${rhoTexto ?? '--'} [${unRho ?? ''}]",
                      "Altura de sucção (hsuc)":
                      "${hsucTexto ?? '--'} [m]",
                      "Perda de carga na sucção (Hf)":
                      "${hfTexto ?? '--'} [m]",
                    },
                    resultados: {
                      "NPSH disponível":
                      "${_fmt(npshDisponivelM, dec: 2)} [m]",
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
}
