import 'package:flutter/material.dart';
import 'package:calculadora_vazao/app/app.dart';
import 'package:calculadora_vazao/services/pdf_service.dart';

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

    this.rhoTexto,
    this.unRho,
    this.qTexto,
    this.unQ,
    this.hbTexto,
    this.unHb,
    this.etaTexto,
  });

  final ThemeData theme;

  final double? phW;
  final double? phKw;
  final double? phCv;

  final double? peixoW;
  final double? peixoKw;
  final double? peixoCv;

  final String? rhoTexto;
  final String? unRho;
  final String? qTexto;
  final String? unQ;
  final String? hbTexto;
  final String? unHb;
  final String? etaTexto;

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
              _linha(label: 'Ph (W)', value: _fmt(phW, dec: 0)),
              _linha(label: 'Ph (kW)', value: _fmt(phKw, dec: 1)),
              _linha(label: 'Ph (CV)', value: _fmt(phCv, dec: 1)),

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
              _linha(label: 'Peixo (W)', value: _fmt(peixoW, dec: 0)),
              _linha(label: 'Peixo (kW)', value: _fmt(peixoKw, dec: 1)),
              _linha(label: 'Peixo (CV)', value: _fmt(peixoCv, dec: 1)),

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

                    if (phW != null) {
                      resultadosPdf["Potência hidráulica [W]"] = _fmt(phW!, dec: 0);
                    }

                    if (phKw != null) {
                      resultadosPdf["Potência hidráulica [kW]"] = _fmt(phKw!, dec: 1);
                    }

                    if (phCv != null) {
                      resultadosPdf["Potência hidráulica [CV]"] = _fmt(phCv!, dec: 1);
                    }

                    if (peixoW != null) {
                      resultadosPdf["Potência de eixo [W]"] = _fmt(peixoW!, dec: 0);
                    }

                    if (peixoKw != null) {
                      resultadosPdf["Potência de eixo [kW]"] = _fmt(peixoKw!, dec: 1);
                    }

                    if (peixoCv != null) {
                      resultadosPdf["Potência de eixo [CV]"] = _fmt(peixoCv!, dec: 1);
                    }

                    PdfService.generateAndShare(
                      titulo: "Cálculo de Potência",
                      entradas: {
                        "Massa específica": "${rhoTexto ?? '--'} [${unRho ?? ''}]",
                        "Vazão": "${qTexto ?? '--'} [${unQ ?? ''}]",
                        "Altura manométrica": "${hbTexto ?? '--'} [${unHb ?? ''}]",
                        if ((etaTexto ?? '').trim().isNotEmpty)
                          "Rendimento": "$etaTexto [% ou fração]",
                      },
                      resultados: resultadosPdf,
                    );

                  },
                ),
              ),

            ],
          ],
        ),
      ),
    );
  }
}
