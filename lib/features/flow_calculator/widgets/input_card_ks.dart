import 'package:flutter/material.dart';
import 'package:calculadora_vazao/app/app.dart';

class InputCardKs extends StatelessWidget {
  const InputCardKs({
    super.key,
    required this.theme,
    required this.formKey,

    required this.vazaoController,
    required this.unidadeVazao,
    required this.onChangedUnidadeVazao,

    required this.diametroController,
    required this.unidadeDiametro,
    required this.onChangedUnidadeDiametro,

    required this.massaEspecificaController,
    required this.unidadeMassaEspecifica,
    required this.onChangedUnidadeMassaEspecifica,

    required this.qtdCotovelo45Controller,
    required this.qtdCotovelo90Controller,
    required this.qtdCurva45Controller,
    required this.qtdCurva90Controller,
    required this.qtdEntradaController,
    required this.qtdSaidaController,
    required this.qtdValvulaGavetaController,
    required this.qtdValvulaGloboController,
    required this.qtdValvulaPeController,
    required this.qtdValvulaRetencaoController,

    required this.erro,
    required this.onCalcular,
    required this.onLimpar,
  });

  final ThemeData theme;
  final GlobalKey<FormState> formKey;

  final TextEditingController vazaoController;
  final String unidadeVazao;
  final ValueChanged<String> onChangedUnidadeVazao;

  final TextEditingController diametroController;
  final String unidadeDiametro;
  final ValueChanged<String> onChangedUnidadeDiametro;

  final TextEditingController massaEspecificaController;
  final String unidadeMassaEspecifica;
  final ValueChanged<String> onChangedUnidadeMassaEspecifica;

  final TextEditingController qtdCotovelo45Controller;
  final TextEditingController qtdCotovelo90Controller;
  final TextEditingController qtdCurva45Controller;
  final TextEditingController qtdCurva90Controller;
  final TextEditingController qtdEntradaController;
  final TextEditingController qtdSaidaController;
  final TextEditingController qtdValvulaGavetaController;
  final TextEditingController qtdValvulaGloboController;
  final TextEditingController qtdValvulaPeController;
  final TextEditingController qtdValvulaRetencaoController;

  final String? erro;
  final VoidCallback onCalcular;
  final VoidCallback onLimpar;

  static const double _wUn = 120; // unidade menor (padrão)

  InputDecoration _dec(String label, String hint) {
    return InputDecoration(
      labelText: label,
      hintText: hint,
      labelStyle: TextStyle(color: AppColors.light.withValues(alpha: 0.90)),
      floatingLabelStyle: const TextStyle(color: AppColors.light),
      hintStyle: TextStyle(color: AppColors.light.withValues(alpha: 0.55)),
      filled: true,
      fillColor: AppColors.dark.withValues(alpha: 0.25),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: AppColors.light.withValues(alpha: 0.25)),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: AppColors.cyan, width: 2),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: AppColors.red, width: 2),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: AppColors.red, width: 2),
      ),
      errorStyle: const TextStyle(color: AppColors.red, fontWeight: FontWeight.w700),
    );
  }

  String? _valObrigatorioPositivo(String? v, String msgVazio) {
    if (v == null || v.trim().isEmpty) return msgVazio;
    final x = double.tryParse(v.replaceAll(',', '.'));
    if (x == null) return 'Valor inválido';
    if (x <= 0) return 'Precisa ser > 0';
    return null;
  }

  String? _valInteiroOuVazio(String? v) {
    final txt = (v ?? '').trim();
    if (txt.isEmpty) return null; // vazio => 0 no cálculo
    final n = double.tryParse(txt.replaceAll(',', '.'));
    if (n == null) return 'Inválido';
    if (n < 0) return 'Não pode < 0';
    return null;
  }

  Widget _qField(String label, TextEditingController controller) {
    return TextFormField(
      controller: controller,
      keyboardType: const TextInputType.numberWithOptions(decimal: true),
      style: const TextStyle(color: AppColors.light, fontWeight: FontWeight.w600),
      decoration: _dec(label, ''),
      validator: _valInteiroOuVazio,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0,
      color: AppColors.dark,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                'Perda Localizada (Ks)',
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w900,
                  color: AppColors.light,
                ),
              ),
              const SizedBox(height: 12),

              // Vazão + unidade
              Row(
                children: [
                  Expanded(
                    child: TextFormField(
                      controller: vazaoController,
                      keyboardType: const TextInputType.numberWithOptions(decimal: true),
                      style: const TextStyle(color: AppColors.light, fontWeight: FontWeight.w600),
                      decoration: _dec('Vazão (Q)', 'Ex: 10'),
                      validator: (v) => _valObrigatorioPositivo(v, 'Informe a vazão'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  SizedBox(
                    width: _wUn,
                    child: DropdownButtonFormField<String>(
                      value: unidadeVazao,
                      isExpanded: true,
                      dropdownColor: AppColors.dark,
                      style: const TextStyle(color: AppColors.light, fontWeight: FontWeight.w700),
                      decoration: _dec('Unidade', ''),
                      items: const [
                        DropdownMenuItem(value: 'm³/s', child: Text('m³/s')),
                        DropdownMenuItem(value: 'm³/min', child: Text('m³/min')),
                        DropdownMenuItem(value: 'm³/h', child: Text('m³/h')),
                        DropdownMenuItem(value: 'L/s', child: Text('L/s')),
                        DropdownMenuItem(value: 'L/min', child: Text('L/min')),
                        DropdownMenuItem(value: 'L/h', child: Text('L/h')),
                      ],
                      onChanged: (v) => onChangedUnidadeVazao(v ?? unidadeVazao),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 12),

              // Diâmetro + unidade
              Row(
                children: [
                  Expanded(
                    child: TextFormField(
                      controller: diametroController,
                      keyboardType: const TextInputType.numberWithOptions(decimal: true),
                      style: const TextStyle(color: AppColors.light, fontWeight: FontWeight.w600),
                      decoration: _dec('Diâmetro interno', 'Ex: 50'),
                      validator: (v) => _valObrigatorioPositivo(v, 'Informe o diâmetro'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  SizedBox(
                    width: _wUn,
                    child: DropdownButtonFormField<String>(
                      value: unidadeDiametro,
                      isExpanded: true,
                      dropdownColor: AppColors.dark,
                      style: const TextStyle(color: AppColors.light, fontWeight: FontWeight.w700),
                      decoration: _dec('Unidade', ''),
                      items: const [
                        DropdownMenuItem(value: 'mm', child: Text('mm')),
                        DropdownMenuItem(value: 'pol', child: Text('pol')),
                      ],
                      onChanged: (v) => onChangedUnidadeDiametro(v ?? unidadeDiametro),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 14),
              Divider(color: AppColors.light.withValues(alpha: 0.15)),
              const SizedBox(height: 10),

              Text(
                'Quantidades (deixe vazio para 0)',
                style: theme.textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.w800,
                  color: AppColors.light,
                ),
              ),
              const SizedBox(height: 12),

              _qField('Cotovelo 45°', qtdCotovelo45Controller),
              const SizedBox(height: 10),
              _qField('Cotovelo 90°', qtdCotovelo90Controller),
              const SizedBox(height: 10),
              _qField('Curva 45°', qtdCurva45Controller),
              const SizedBox(height: 10),
              _qField('Curva 90°', qtdCurva90Controller),
              const SizedBox(height: 10),
              _qField('Entrada', qtdEntradaController),
              const SizedBox(height: 10),
              _qField('Saída', qtdSaidaController),
              const SizedBox(height: 10),
              _qField('Válvula gaveta', qtdValvulaGavetaController),
              const SizedBox(height: 10),
              _qField('Válvula globo', qtdValvulaGloboController),
              const SizedBox(height: 10),
              _qField('Válvula pé', qtdValvulaPeController),
              const SizedBox(height: 10),
              _qField('Válvula retenção', qtdValvulaRetencaoController),

              const SizedBox(height: 14),
              Divider(color: AppColors.light.withValues(alpha: 0.15)),
              const SizedBox(height: 10),

              Text(
                'Massa específica (opcional — para ΔP)',
                style: theme.textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.w800,
                  color: AppColors.light,
                ),
              ),
              const SizedBox(height: 12),

              Row(
                children: [
                  Expanded(
                    child: TextFormField(
                      controller: massaEspecificaController,
                      keyboardType: const TextInputType.numberWithOptions(decimal: true),
                      style: const TextStyle(color: AppColors.light, fontWeight: FontWeight.w600),
                      decoration: _dec('Massa específica (ρ)', 'Ex: 1000'),
                      validator: (v) {
                        final t = (v ?? '').trim();
                        if (t.isEmpty) return null; // opcional
                        return _valObrigatorioPositivo(v, 'Informe ρ');
                      },
                    ),
                  ),
                  const SizedBox(width: 12),
                  SizedBox(
                    width: _wUn,
                    child: DropdownButtonFormField<String>(
                      value: unidadeMassaEspecifica,
                      isExpanded: true,
                      dropdownColor: AppColors.dark,
                      style: const TextStyle(color: AppColors.light, fontWeight: FontWeight.w700),
                      decoration: _dec('Unidade', ''),
                      items: const [
                        DropdownMenuItem(value: 'kg/m³', child: Text('kg/m³')),
                        DropdownMenuItem(value: 'g/cm³', child: Text('g/cm³')),
                      ],
                      onChanged: (v) => onChangedUnidadeMassaEspecifica(v ?? unidadeMassaEspecifica),
                    ),
                  ),
                ],
              ),

              if (erro != null) ...[
                const SizedBox(height: 12),
                Text(
                  erro!,
                  style: const TextStyle(color: AppColors.red, fontWeight: FontWeight.w900),
                ),
              ],

              const SizedBox(height: 16),

              FilledButton.icon(
                onPressed: onCalcular,
                icon: const Icon(Icons.calculate),
                label: const Text('Calcular'),
                style: FilledButton.styleFrom(
                  backgroundColor: AppColors.blue,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                ),
              ),
              const SizedBox(height: 12),

              OutlinedButton.icon(
                onPressed: onLimpar,
                icon: const Icon(Icons.refresh),
                label: const Text('Limpar'),
                style: OutlinedButton.styleFrom(
                  foregroundColor: AppColors.light,
                  side: BorderSide(color: AppColors.light.withValues(alpha: 0.35)),
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
