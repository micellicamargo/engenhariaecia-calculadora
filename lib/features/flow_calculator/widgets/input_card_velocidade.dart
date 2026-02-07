import 'package:flutter/material.dart';
import 'package:calculadora_vazao/app/app.dart';

class InputCardVelocidade extends StatelessWidget {
  const InputCardVelocidade({
    super.key,
    required this.theme,
    required this.formKey,
    required this.vazaoController,
    required this.diametroController,
    required this.unidadeVazao,
    required this.unidadeDiametro,
    required this.onChangedUnidadeVazao,
    required this.onChangedUnidadeDiametro,
    required this.erro,
    required this.onCalcular,
    required this.onLimpar,
  });

  final ThemeData theme;
  final GlobalKey<FormState> formKey;

  final TextEditingController vazaoController;
  final TextEditingController diametroController;

  final String unidadeVazao;     // m³/h, m³/min, m³/s, L/h, L/min, L/s
  final String unidadeDiametro;  // mm, pol

  final void Function(String v) onChangedUnidadeVazao;
  final void Function(String v) onChangedUnidadeDiametro;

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

              // Vazão
              Row(
                children: [
                  Expanded(
                    child: TextFormField(
                      controller: vazaoController,
                      keyboardType: const TextInputType.numberWithOptions(decimal: true),
                      style: const TextStyle(color: AppColors.light, fontWeight: FontWeight.w600),
                      decoration: _dec('Vazão', 'Ex: 12,5'),
                      validator: (v) {
                        if (v == null || v.trim().isEmpty) return 'Informe a vazão';
                        final x = double.tryParse(v.replaceAll(',', '.'));
                        if (x == null) return 'Valor inválido';
                        if (x <= 0) return 'Precisa ser > 0';
                        return null;
                      },
                    ),
                  ),
                  const SizedBox(width: 12),
                  SizedBox(
                    width: 140,
                    child: DropdownButtonFormField<String>(
                      value: unidadeVazao,
                      dropdownColor: AppColors.dark,
                      style: const TextStyle(color: AppColors.light, fontWeight: FontWeight.w700),
                      decoration: _dec('Unidade', ''),
                      items: const [
                        DropdownMenuItem(value: 'm³/h', child: Text('m³/h')),
                        DropdownMenuItem(value: 'm³/min', child: Text('m³/min')),
                        DropdownMenuItem(value: 'm³/s', child: Text('m³/s')),
                        DropdownMenuItem(value: 'L/h', child: Text('L/h')),
                        DropdownMenuItem(value: 'L/min', child: Text('L/min')),
                        DropdownMenuItem(value: 'L/s', child: Text('L/s')),
                      ],
                      onChanged: (v) => onChangedUnidadeVazao(v ?? 'm³/h'),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 12),

              // Diâmetro
              Row(
                children: [
                  Expanded(
                    child: TextFormField(
                      controller: diametroController,
                      keyboardType: const TextInputType.numberWithOptions(decimal: true),
                      style: const TextStyle(color: AppColors.light, fontWeight: FontWeight.w600),
                      decoration: _dec('Diâmetro interno', 'Ex: 50'),
                      validator: (v) {
                        if (v == null || v.trim().isEmpty) return 'Informe o diâmetro';
                        final x = double.tryParse(v.replaceAll(',', '.'));
                        if (x == null) return 'Valor inválido';
                        if (x <= 0) return 'Precisa ser > 0';
                        return null;
                      },
                    ),
                  ),
                  const SizedBox(width: 12),
                  SizedBox(
                    width: 140,
                    child: DropdownButtonFormField<String>(
                      value: unidadeDiametro,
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
