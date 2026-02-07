import 'package:flutter/material.dart';
import 'package:calculadora_vazao/app/app.dart';

class InputCardPerdaCarga extends StatelessWidget {
  const InputCardPerdaCarga({
    super.key,
    required this.theme,
    required this.formKey,
    required this.vazaoController,
    required this.unidadeVazao,
    required this.onChangedUnidadeVazao,
    required this.diametroController,
    required this.unidadeDiametro,
    required this.onChangedUnidadeDiametro,
    required this.comprimentoController,
    required this.material,
    required this.onChangedMaterial,
    required this.massaEspecificaController,
    required this.unidadeMassaEspecifica,
    required this.onChangedUnidadeMassaEspecifica,
    required this.viscosidadeController,
    required this.unidadeViscosidade,
    required this.onChangedUnidadeViscosidade,
    required this.erro,
    required this.onCalcular,
    required this.onLimpar,
  });

  final ThemeData theme;
  final GlobalKey<FormState> formKey;

  final TextEditingController vazaoController;
  final String unidadeVazao;
  final void Function(String v) onChangedUnidadeVazao;

  final TextEditingController diametroController;
  final String unidadeDiametro;
  final void Function(String v) onChangedUnidadeDiametro;

  final TextEditingController comprimentoController;

  final String material;
  final void Function(String v) onChangedMaterial;

  final TextEditingController massaEspecificaController;
  final String unidadeMassaEspecifica;
  final void Function(String v) onChangedUnidadeMassaEspecifica;

  final TextEditingController viscosidadeController;
  final String unidadeViscosidade;
  final void Function(String v) onChangedUnidadeViscosidade;

  final String? erro;
  final VoidCallback onCalcular;
  final VoidCallback onLimpar;

  static const double _wUn = 120; // <- largura menor p/ unidades (padrão do app)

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

  String? _valPositivo(String? v, String msgVazio) {
    if (v == null || v.trim().isEmpty) return msgVazio;
    final x = double.tryParse(v.replaceAll(',', '.'));
    if (x == null) return 'Valor inválido';
    if (x <= 0) return 'Precisa ser > 0';
    return null;
  }

  @override
  Widget build(BuildContext context) {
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

              // Vazão + Unidade (unidade menor)
              Row(
                children: [
                  Expanded(
                    child: TextFormField(
                      controller: vazaoController,
                      keyboardType: const TextInputType.numberWithOptions(decimal: true),
                      style: const TextStyle(color: AppColors.light, fontWeight: FontWeight.w600),
                      decoration: _dec('Vazão', 'Ex: 10'),
                      validator: (v) => _valPositivo(v, 'Informe a vazão'),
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
                      onChanged: (v) => onChangedUnidadeVazao(v ?? 'm³/h'),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 12),

              // Diâmetro + Unidade (unidade menor)
              Row(
                children: [
                  Expanded(
                    child: TextFormField(
                      controller: diametroController,
                      keyboardType: const TextInputType.numberWithOptions(decimal: true),
                      style: const TextStyle(color: AppColors.light, fontWeight: FontWeight.w600),
                      decoration: _dec('Diâmetro', 'Ex: 50'),
                      validator: (v) => _valPositivo(v, 'Informe o diâmetro'),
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
                      onChanged: (v) => onChangedUnidadeDiametro(v ?? 'mm'),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 12),

              // Comprimento (m)
              TextFormField(
                controller: comprimentoController,
                keyboardType: const TextInputType.numberWithOptions(decimal: true),
                style: const TextStyle(color: AppColors.light, fontWeight: FontWeight.w600),
                decoration: _dec('Comprimento da tubulação (m)', 'Ex: 120'),
                validator: (v) => _valPositivo(v, 'Informe o comprimento'),
              ),

              const SizedBox(height: 12),

              // Material
              DropdownButtonFormField<String>(
                value: material,
                isExpanded: true,
                dropdownColor: AppColors.dark,
                style: const TextStyle(color: AppColors.light, fontWeight: FontWeight.w700),
                decoration: _dec('Material da tubulação', ''),
                items: const [
                  DropdownMenuItem(value: 'Aço carbono', child: Text('Aço carbono (novo/comercial)')),
                  DropdownMenuItem(value: 'Aço inox', child: Text('Aço inox')),
                  DropdownMenuItem(value: 'PVC', child: Text('PVC')),
                  DropdownMenuItem(value: 'PEAD', child: Text('PEAD')),
                  DropdownMenuItem(value: 'Ferro fundido', child: Text('Ferro fundido')),
                ],
                onChanged: (v) => onChangedMaterial(v ?? 'Aço carbono'),
              ),

              const SizedBox(height: 12),

              // Massa específica + Unidade (unidade menor)
              Row(
                children: [
                  Expanded(
                    child: TextFormField(
                      controller: massaEspecificaController,
                      keyboardType: const TextInputType.numberWithOptions(decimal: true),
                      style: const TextStyle(color: AppColors.light, fontWeight: FontWeight.w600),
                      decoration: _dec('Massa específica (ρ)', 'Ex: 1000'),
                      validator: (v) => _valPositivo(v, 'Informe ρ'),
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
                      onChanged: (v) => onChangedUnidadeMassaEspecifica(v ?? 'kg/m³'),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 12),

              // Viscosidade + Unidade (unidade menor)
              Row(
                children: [
                  Expanded(
                    child: TextFormField(
                      controller: viscosidadeController,
                      keyboardType: const TextInputType.numberWithOptions(decimal: true),
                      style: const TextStyle(color: AppColors.light, fontWeight: FontWeight.w600),
                      decoration: _dec('Viscosidade dinâmica (μ)', 'Ex: 1'),
                      validator: (v) => _valPositivo(v, 'Informe μ'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  SizedBox(
                    width: _wUn,
                    child: DropdownButtonFormField<String>(
                      value: unidadeViscosidade,
                      isExpanded: true,
                      dropdownColor: AppColors.dark,
                      style: const TextStyle(color: AppColors.light, fontWeight: FontWeight.w700),
                      decoration: _dec('Unidade', ''),
                      items: const [
                        DropdownMenuItem(value: 'cP', child: Text('cP')),
                        DropdownMenuItem(value: 'Pa·s', child: Text('Pa·s')),
                      ],
                      onChanged: (v) => onChangedUnidadeViscosidade(v ?? 'cP'),
                    ),
                  ),
                ],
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
