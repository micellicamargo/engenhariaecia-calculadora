import 'package:flutter/material.dart';
import 'package:calculadora_vazao/app/app.dart';

class InputCardNpsh extends StatelessWidget {
  const InputCardNpsh({
    super.key,
    required this.theme,
    required this.formKey,

    required this.p1Controller,
    required this.unP1,
    required this.onChangedUnP1,

    required this.pvController,
    required this.unPv,
    required this.onChangedUnPv,

    required this.rhoController,
    required this.unRho,
    required this.onChangedUnRho,

    required this.hsucController,
    required this.hfController,

    required this.erro,
    required this.onCalcular,
    required this.onLimpar,
  });

  final ThemeData theme;
  final GlobalKey<FormState> formKey;

  final TextEditingController p1Controller;
  final String unP1;
  final ValueChanged<String> onChangedUnP1;

  final TextEditingController pvController;
  final String unPv;
  final ValueChanged<String> onChangedUnPv;

  final TextEditingController rhoController;
  final String unRho;
  final ValueChanged<String> onChangedUnRho;

  final TextEditingController hsucController;
  final TextEditingController hfController;

  final String? erro;
  final VoidCallback onCalcular;
  final VoidCallback onLimpar;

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

  String? _valNumObrigatorio(String? v, String msg) {
    if (v == null || v.trim().isEmpty) return msg;
    final x = double.tryParse(v.replaceAll(',', '.'));
    if (x == null) return 'Valor inválido';
    return null;
  }

  String? _valP1Abs(String? v) {
    final r = _valNumObrigatorio(v, 'Informe P1');
    if (r != null) return r;
    final x = double.parse(v!.replaceAll(',', '.'));
    if (x < 0) return 'P1 deve ser ≥ 0';
    return null;
  }

  String? _valPvAbs(String? v) {
    final r = _valNumObrigatorio(v, 'Informe Pv');
    if (r != null) return r;
    final x = double.parse(v!.replaceAll(',', '.'));
    if (x <= 0) return 'Pv deve ser > 0';
    return null;
  }

  String? _valRho(String? v) {
    final r = _valNumObrigatorio(v, 'Informe ρ');
    if (r != null) return r;
    final x = double.parse(v!.replaceAll(',', '.'));
    if (x <= 0) return 'ρ deve ser > 0';
    return null;
  }

  String? _valHf(String? v) {
    final r = _valNumObrigatorio(v, 'Informe hf');
    if (r != null) return r;
    final x = double.parse(v!.replaceAll(',', '.'));
    if (x < 0) return 'hf deve ser ≥ 0';
    return null;
  }

  @override
  Widget build(BuildContext context) {
    const unWidth = 120.0; // <- menor, no seu padrão

    return Card(
      elevation: 0,
      color: AppColors.dark,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                'Entradas de Dados',
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w900,
                  color: AppColors.light,
                ),
              ),
              const SizedBox(height: 12),

              // P1 + unidade
              Row(
                children: [
                  Expanded(
                    child: TextFormField(
                      controller: p1Controller,
                      keyboardType: const TextInputType.numberWithOptions(decimal: true),
                      style: const TextStyle(color: AppColors.light, fontWeight: FontWeight.w600),
                      decoration: _dec('P1 (pressão absoluta no reservatório)', 'Ex: 1,013'),
                      validator: _valP1Abs,
                    ),
                  ),
                  const SizedBox(width: 12),
                  SizedBox(
                    width: unWidth,
                    child: DropdownButtonFormField<String>(
                      value: unP1,
                      isExpanded: true,
                      dropdownColor: AppColors.dark,
                      style: const TextStyle(color: AppColors.light, fontWeight: FontWeight.w700),
                      decoration: _dec('Unidade', ''),
                      items: const [
                        DropdownMenuItem(value: 'Pa', child: Text('Pa')),
                        DropdownMenuItem(value: 'kPa', child: Text('kPa')),
                        DropdownMenuItem(value: 'MPa', child: Text('MPa')),
                        DropdownMenuItem(value: 'bar', child: Text('bar')),
                        DropdownMenuItem(value: 'psi', child: Text('psi')),
                        DropdownMenuItem(value: 'mmHg', child: Text('mmHg')),
                        DropdownMenuItem(value: 'inHg', child: Text('inHg')),
                        DropdownMenuItem(value: 'mca', child: Text('mca')),
                      ],
                      onChanged: (v) => onChangedUnP1(v ?? 'bar'),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 12),

              // Pv + unidade
              Row(
                children: [
                  Expanded(
                    child: TextFormField(
                      controller: pvController,
                      keyboardType: const TextInputType.numberWithOptions(decimal: true),
                      style: const TextStyle(color: AppColors.light, fontWeight: FontWeight.w600),
                      decoration: _dec('Pv (pressão de vapor absoluta)', 'Ex: 0,03'),
                      validator: _valPvAbs,
                    ),
                  ),
                  const SizedBox(width: 12),
                  SizedBox(
                    width: unWidth,
                    child: DropdownButtonFormField<String>(
                      value: unPv,
                      isExpanded: true,
                      dropdownColor: AppColors.dark,
                      style: const TextStyle(color: AppColors.light, fontWeight: FontWeight.w700),
                      decoration: _dec('Unidade', ''),
                      items: const [
                        DropdownMenuItem(value: 'Pa', child: Text('Pa')),
                        DropdownMenuItem(value: 'kPa', child: Text('kPa')),
                        DropdownMenuItem(value: 'MPa', child: Text('MPa')),
                        DropdownMenuItem(value: 'bar', child: Text('bar')),
                        DropdownMenuItem(value: 'psi', child: Text('psi')),
                        DropdownMenuItem(value: 'mmHg', child: Text('mmHg')),
                        DropdownMenuItem(value: 'inHg', child: Text('inHg')),
                        DropdownMenuItem(value: 'mca', child: Text('mca')),
                      ],
                      onChanged: (v) => onChangedUnPv(v ?? 'bar'),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 12),

              // ρ + unidade
              Row(
                children: [
                  Expanded(
                    child: TextFormField(
                      controller: rhoController,
                      keyboardType: const TextInputType.numberWithOptions(decimal: true),
                      style: const TextStyle(color: AppColors.light, fontWeight: FontWeight.w600),
                      decoration: _dec('ρ (massa específica)', 'Ex: 1000'),
                      validator: _valRho,
                    ),
                  ),
                  const SizedBox(width: 12),
                  SizedBox(
                    width: unWidth,
                    child: DropdownButtonFormField<String>(
                      value: unRho,
                      isExpanded: true,
                      dropdownColor: AppColors.dark,
                      style: const TextStyle(color: AppColors.light, fontWeight: FontWeight.w700),
                      decoration: _dec('Unidade', ''),
                      items: const [
                        DropdownMenuItem(value: 'kg/m³', child: Text('kg/m³')),
                        DropdownMenuItem(value: 'g/cm³', child: Text('g/cm³')),
                      ],
                      onChanged: (v) => onChangedUnRho(v ?? 'kg/m³'),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 12),

              // hsuc
              TextFormField(
                controller: hsucController,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                  signed: true,
                ),
                style: const TextStyle(color: AppColors.light, fontWeight: FontWeight.w600),
                decoration: _dec(
                  'hsuc (altura geométrica de sucção) [m]',
                  'Ex: -3 ou 3',
                ),
                validator: (v) => _valNumObrigatorio(v, 'Informe hsuc'),
              ),

              const SizedBox(height: 12),

              // hf
              TextFormField(
                controller: hfController,
                keyboardType: const TextInputType.numberWithOptions(decimal: true),
                style: const TextStyle(color: AppColors.light, fontWeight: FontWeight.w600),
                decoration: _dec('hf (perda de carga na sucção) [m]', 'Ex: 1,2'),
                validator: _valHf,
              ),

              const SizedBox(height: 14),
              if (erro != null)
                Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: Text(
                    erro!,
                    style: const TextStyle(color: AppColors.red, fontWeight: FontWeight.w900),
                  ),
                ),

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
