import 'package:flutter/material.dart';
import 'package:calculadora_vazao/app/app.dart';

class InputCardPotencia extends StatelessWidget {
  const InputCardPotencia({
    super.key,
    required this.theme,
    required this.formKey,

    required this.rhoController,
    required this.unRho,
    required this.onChangedUnRho,

    required this.qController,
    required this.unQ,
    required this.onChangedUnQ,

    required this.hbController,
    required this.unHb,
    required this.onChangedUnHb,

    required this.etaController,

    required this.erro,
    required this.onCalcular,
    required this.onLimpar,
  });

  final ThemeData theme;
  final GlobalKey<FormState> formKey;

  final TextEditingController rhoController;
  final String unRho;
  final ValueChanged<String> onChangedUnRho;

  final TextEditingController qController;
  final String unQ;
  final ValueChanged<String> onChangedUnQ;

  final TextEditingController hbController;
  final String unHb;
  final ValueChanged<String> onChangedUnHb;

  final TextEditingController etaController; // opcional

  final String? erro;
  final VoidCallback onCalcular;
  final VoidCallback onLimpar;

  // === DECORATION PADRÃO (igual aos outros inputs) ===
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
      errorStyle: const TextStyle(
        color: AppColors.red,
        fontWeight: FontWeight.w700,
      ),
    );
  }

  String? _valObrigatorioPositivo(String? v, String nome) {
    if (v == null || v.trim().isEmpty) return 'Informe $nome';
    final n = double.tryParse(v.replaceAll(',', '.'));
    if (n == null) return 'Valor inválido';
    if (n <= 0) return 'Precisa ser > 0';
    return null;
  }

  String? _valEtaOpcional(String? v) {
    if (v == null || v.trim().isEmpty) return null;
    final n = double.tryParse(v.replaceAll(',', '.'));
    if (n == null) return 'Valor inválido';
    if (n <= 0) return 'Precisa ser > 0';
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

              // ===== Massa específica =====
              Row(
                children: [
                  Expanded(
                    flex: 5,
                    child: TextFormField(
                      controller: rhoController,
                      keyboardType: const TextInputType.numberWithOptions(decimal: true),
                      style: const TextStyle(color: AppColors.light, fontWeight: FontWeight.w600),
                      decoration: _dec('Massa específica (ρ)', 'Ex: 1000'),
                      validator: (v) => _valObrigatorioPositivo(v, 'ρ'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    flex: 3,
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

              // ===== Vazão =====
              Row(
                children: [
                  Expanded(
                    flex: 5,
                    child: TextFormField(
                      controller: qController,
                      keyboardType: const TextInputType.numberWithOptions(decimal: true),
                      style: const TextStyle(color: AppColors.light, fontWeight: FontWeight.w600),
                      decoration: _dec('Vazão (Q)', 'Ex: 50'),
                      validator: (v) => _valObrigatorioPositivo(v, 'Q'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    flex: 3,
                    child: DropdownButtonFormField<String>(
                      value: unQ,
                      isExpanded: true,
                      dropdownColor: AppColors.dark,
                      style: const TextStyle(color: AppColors.light, fontWeight: FontWeight.w700),
                      decoration: _dec('Unidade', ''),
                      items: const [
                        DropdownMenuItem(value: 'm³/s', child: Text('m³/s')),
                        DropdownMenuItem(value: 'm³/h', child: Text('m³/h')),
                        DropdownMenuItem(value: 'L/s', child: Text('L/s')),
                        DropdownMenuItem(value: 'L/min', child: Text('L/min')),
                      ],
                      onChanged: (v) => onChangedUnQ(v ?? 'm³/h'),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 12),

              // ===== Altura manométrica =====
              Row(
                children: [
                  Expanded(
                    flex: 5,
                    child: TextFormField(
                      controller: hbController,
                      keyboardType: const TextInputType.numberWithOptions(decimal: true),
                      style: const TextStyle(color: AppColors.light, fontWeight: FontWeight.w600),
                      decoration: _dec('Altura manométrica (Hb)', 'Ex: 30'),
                      validator: (v) => _valObrigatorioPositivo(v, 'Hb'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    flex: 3,
                    child: DropdownButtonFormField<String>(
                      value: unHb,
                      isExpanded: true,
                      dropdownColor: AppColors.dark,
                      style: const TextStyle(color: AppColors.light, fontWeight: FontWeight.w700),
                      decoration: _dec('Unidade', ''),
                      items: const [
                        DropdownMenuItem(value: 'm', child: Text('m')),
                      ],
                      onChanged: (v) => onChangedUnHb(v ?? 'm'),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 12),

              // ===== Rendimento (opcional) =====
              TextFormField(
                controller: etaController,
                keyboardType: const TextInputType.numberWithOptions(decimal: true),
                style: const TextStyle(color: AppColors.light, fontWeight: FontWeight.w600),
                decoration: _dec('Rendimento (η) – opcional', 'Ex: 70 ou 0,70'),
                validator: _valEtaOpcional,
              ),

              const SizedBox(height: 14),

              if (erro != null)
                Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: Text(
                    erro!,
                    style: const TextStyle(
                      color: AppColors.red,
                      fontWeight: FontWeight.w900,
                    ),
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
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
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
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
