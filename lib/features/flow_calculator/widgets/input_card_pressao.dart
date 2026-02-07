import 'package:flutter/material.dart';
import 'package:calculadora_vazao/app/app.dart';

class InputCardPressao extends StatelessWidget {
  const InputCardPressao({
    super.key,
    required this.theme,
    required this.formKey,
    required this.pressaoController,
    required this.unidadePressao,
    required this.onChangedUnidadePressao,
    required this.erro,
    required this.onCalcular,
    required this.onLimpar,
  });

  final ThemeData theme;
  final GlobalKey<FormState> formKey;

  final TextEditingController pressaoController;

  final String unidadePressao;
  final void Function(String v) onChangedUnidadePressao;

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
                  // Pressão menor
                  Expanded(
                    flex: 5,
                    child: TextFormField(
                      controller: pressaoController,
                      keyboardType: const TextInputType.numberWithOptions(decimal: true),
                      style: const TextStyle(color: AppColors.light, fontWeight: FontWeight.w600),
                      decoration: _dec('Pressão', 'Ex: 10'),
                      validator: (v) {
                        if (v == null || v.trim().isEmpty) return 'Informe a pressão';
                        final x = double.tryParse(v.replaceAll(',', '.'));
                        if (x == null) return 'Valor inválido';
                        if (x <= 0) return 'Precisa ser > 0';
                        return null;
                      },
                    ),
                  ),
                  const SizedBox(width: 12),

                  // Unidade maior
                  Expanded(
                    flex: 6,
                    child: DropdownButtonFormField<String>(
                      value: unidadePressao,
                      isExpanded: true, // importantíssimo
                      dropdownColor: AppColors.dark,
                      style: const TextStyle(color: AppColors.light, fontWeight: FontWeight.w700),
                      decoration: _dec('Unidade', ''),

                      // Mostra curto quando selecionado (evita quebrar)
                      selectedItemBuilder: (context) {
                        const labels = [
                          'Pa', 'kPa', 'MPa', 'bar (≈ kgf/cm²)', 'psi', 'mmHg', 'mca', 'inHg',
                        ];
                        return labels
                            .map((t) => Text(t, overflow: TextOverflow.ellipsis, maxLines: 1))
                            .toList();
                      },

                      items: const [
                        DropdownMenuItem(value: 'Pa', child: Text('Pa')),
                        DropdownMenuItem(value: 'kPa', child: Text('kPa')),
                        DropdownMenuItem(value: 'MPa', child: Text('MPa')),
                        DropdownMenuItem(value: 'bar', child: Text('bar (≈ kgf/cm²)')),
                        DropdownMenuItem(value: 'psi', child: Text('psi')),
                        DropdownMenuItem(value: 'mmHg', child: Text('mmHg')),
                        DropdownMenuItem(value: 'mca', child: Text('mca')),
                        DropdownMenuItem(value: 'inHg', child: Text('inHg')),
                      ],
                      onChanged: (v) => onChangedUnidadePressao(v ?? 'bar'),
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
