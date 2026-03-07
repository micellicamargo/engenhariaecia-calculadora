import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:calculadora_vazao/app/app.dart';
import 'package:calculadora_vazao/services/pdf_service.dart';


class ResultsCardPerdaCarga extends StatelessWidget {
  const ResultsCardPerdaCarga({
    super.key,
    required this.theme,
    required this.vMps,
    required this.re,
    required this.f,
    required this.hf,
    required this.dpPa,
    required this.dpBar,

    this.vazaoTexto,
    this.unVazao,
    this.diametroTexto,
    this.unDiametro,
    this.comprimentoTexto,
    this.materialTexto,
    this.rhoTexto,
    this.unRho,
    this.viscosidadeTexto,
    this.unViscosidade,
  });

  final ThemeData theme;
  final double? vMps;
  final double? re;
  final double? f;
  final double? hf;
  final double? dpPa;
  final double? dpBar;

  final String? vazaoTexto;
  final String? unVazao;
  final String? diametroTexto;
  final String? unDiametro;
  final String? comprimentoTexto;
  final String? materialTexto;
  final String? rhoTexto;
  final String? unRho;
  final String? viscosidadeTexto;
  final String? unViscosidade;
  @override
  Widget build(BuildContext context) {
    final temResultado = vMps != null && re != null && f != null && hf != null && dpPa != null && dpBar != null;

    return Card(
      elevation: 0,
      color: AppColors.dark,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: !temResultado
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
              'Preencha os dados e toque em “Calcular”.',
              style: theme.textTheme.bodyMedium?.copyWith(
                color: AppColors.light.withValues(alpha: 0.85),
              ),
            ),
          ],
        )
            : _ResultsBlock(
          theme: theme,
          vMps: vMps!,
          re: re!,
          f: f!,
          hf: hf!,
          dpPa: dpPa!,
          dpBar: dpBar!,
          vazaoTexto: vazaoTexto,
          unVazao: unVazao,
          diametroTexto: diametroTexto,
          unDiametro: unDiametro,
          comprimentoTexto: comprimentoTexto,
          materialTexto: materialTexto,
          rhoTexto: rhoTexto,
          unRho: unRho,
          viscosidadeTexto: viscosidadeTexto,
          unViscosidade: unViscosidade,

        ),
      ),
    );
  }
}

class _ResultsBlock extends StatelessWidget {
  const _ResultsBlock({
    required this.theme,
    required this.vMps,
    required this.re,
    required this.f,
    required this.hf,
    required this.dpPa,
    required this.dpBar,
    this.vazaoTexto,
    this.unVazao,
    this.diametroTexto,
    this.unDiametro,
    this.comprimentoTexto,
    this.materialTexto,
    this.rhoTexto,
    this.unRho,
    this.viscosidadeTexto,
    this.unViscosidade,
  });

  final ThemeData theme;
  final double vMps;
  final double re;
  final double f;
  final double hf;
  final double dpPa;
  final double dpBar;

  final String? vazaoTexto;
  final String? unVazao;
  final String? diametroTexto;
  final String? unDiametro;
  final String? comprimentoTexto;
  final String? materialTexto;
  final String? rhoTexto;
  final String? unRho;
  final String? viscosidadeTexto;
  final String? unViscosidade;

  String _fmt(double v, int dec) {
    final nf = NumberFormat.decimalPattern('pt_BR')
      ..minimumFractionDigits = dec
      ..maximumFractionDigits = dec;
    return nf.format(v);
  }

  BoxDecoration _box() {
    return BoxDecoration(
      color: AppColors.light,
      borderRadius: BorderRadius.circular(16),
      border: Border.all(color: AppColors.dark.withValues(alpha: 0.15)),
    );
  }

  Widget _linha(String label, String valor) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Text(
              label,
              style: theme.textTheme.bodyMedium?.copyWith(color: AppColors.dark),
              overflow: TextOverflow.ellipsis,
            ),
          ),
          const SizedBox(width: 12),
          Text(
            valor,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: AppColors.dark,
              fontWeight: FontWeight.w900,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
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
                'Perda de carga distribuída',
                style: theme.textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.w900,
                  color: AppColors.dark,
                ),
              ),
              const SizedBox(height: 10),

              _linha('Velocidade média (m/s)', _fmt(vMps, 3)),
              _linha('Reynolds (Re)', _fmt(re, 0)),
              _linha('Fator de atrito (f)', _fmt(f, 4)),
              _linha('Perda de carga (m)', _fmt(hf, 2)),
              const SizedBox(height: 6),
              _linha('ΔP (Pa)', _fmt(dpPa, 0)),
              _linha('ΔP (bar)', _fmt(dpBar, 3)),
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
              PdfService.generateAndShare(
                titulo: "Perda de Carga Distribuída",
                entradas: {
                  "Vazão": "${vazaoTexto ?? '--'} [${unVazao ?? ''}]",
                  "Diâmetro": "${diametroTexto ?? '--'} [${unDiametro ?? ''}]",
                  "Comprimento da tubulação": "${comprimentoTexto ?? '--'} [m]",
                  "Material da tubulação": materialTexto ?? '--',
                  "Massa específica": "${rhoTexto ?? '--'} [${unRho ?? ''}]",
                  "Viscosidade": "${viscosidadeTexto ?? '--'} [${unViscosidade ?? ''}]",
                },
                resultados: {
                  "Velocidade média": "${_fmt(vMps, 2)} [m/s]",
                  "Reynolds (Re)": _fmt(re, 0),
                  "Fator de atrito (f)": _fmt(f, 4),
                  "Perda de carga": "${_fmt(hf, 3)} [m]",
                  "Diferencial de pressão [Pa]": _fmt(dpPa, 0),
                  "Diferencial de pressão [bar]": _fmt(dpBar, 1),
                },
              );
            },
          ),
        ),
      ],
    );
  }
}
