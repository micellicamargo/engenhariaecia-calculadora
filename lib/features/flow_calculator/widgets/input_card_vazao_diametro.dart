import 'package:flutter/material.dart';
import 'package:calculadora_vazao/app/app.dart';

class InputCardVazaoDiametro extends StatelessWidget {
  const InputCardVazaoDiametro({
    super.key,
    required this.theme,
    required this.formKey,
    required this.volumeController,
    required this.tempoController,
    required this.unidadeVolume,
    required this.unidadeTempo,
    required this.onChangedUnidadeVolume,
    required this.onChangedUnidadeTempo,
    required this.erro,
    required this.onCalcular,
    required this.onLimpar,
  });

  final ThemeData theme;
  final GlobalKey<FormState> formKey;

  final TextEditingController volumeController;
  final TextEditingController tempoController;

  final String unidadeVolume;
  final String unidadeTempo;

  final void Function(String v) onChangedUnidadeVolume;
  final void Function(String v) onChangedUnidadeTempo;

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

              Row(
                children: [
                  Expanded(
                    child: TextFormField(
                      controller: volumeController,
                      keyboardType: const TextInputType.numberWithOptions(decimal: true),
                      style: const TextStyle(color: AppColors.light, fontWeight: FontWeight.w600),
                      decoration: _dec('Volume', 'Ex: 10,5'),
                      validator: (v) {
                        if (v == null || v.trim().isEmpty) return 'Informe o volume';
                        final x = double.tryParse(v.replaceAll(',', '.'));
                        if (x == null) return 'Valor inválido';
                        if (x <= 0) return 'Precisa ser > 0';
                        return null;
                      },
                    ),
                  ),
                  const SizedBox(width: 12),
                  SizedBox(
                    width: 120,
                    child: DropdownButtonFormField<String>(
                      value: unidadeVolume,
                      dropdownColor: AppColors.dark,
                      style: const TextStyle(color: AppColors.light, fontWeight: FontWeight.w700),
                      decoration: _dec('Unidade', ''),
                      items: const [
                        DropdownMenuItem(value: 'm³', child: Text('m³')),
                        DropdownMenuItem(value: 'L', child: Text('L')),
                      ],
                      onChanged: (v) => onChangedUnidadeVolume(v ?? 'm³'),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 12),

              Row(
                children: [
                  Expanded(
                    child: TextFormField(
                      controller: tempoController,
                      keyboardType: const TextInputType.numberWithOptions(decimal: true),
                      style: const TextStyle(color: AppColors.light, fontWeight: FontWeight.w600),
                      decoration: _dec('Tempo', 'Ex: 2'),
                      validator: (v) {
                        if (v == null || v.trim().isEmpty) return 'Informe o tempo';
                        final x = double.tryParse(v.replaceAll(',', '.'));
                        if (x == null) return 'Valor inválido';
                        if (x <= 0) return 'Precisa ser > 0';
                        return null;
                      },
                    ),
                  ),
                  const SizedBox(width: 12),
                  SizedBox(
                    width: 120,
                    child: DropdownButtonFormField<String>(
                      value: unidadeTempo,
                      dropdownColor: AppColors.dark,
                      style: const TextStyle(color: AppColors.light, fontWeight: FontWeight.w700),
                      decoration: _dec('Unidade', ''),
                      items: const [
                        DropdownMenuItem(value: 's', child: Text('s')),
                        DropdownMenuItem(value: 'min', child: Text('min')),
                        DropdownMenuItem(value: 'h', child: Text('h')),
                      ],
                      onChanged: (v) => onChangedUnidadeTempo(v ?? 'h'),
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
