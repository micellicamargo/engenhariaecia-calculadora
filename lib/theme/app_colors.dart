import 'package:flutter/material.dart';

class AppColors {
  // Paleta (da sua imagem)
  static const Color red = Color(0xFFF92F39);        // F92F39
  static const Color blue = Color(0xFF18206F);       // 18206F
  static const Color gold = Color(0xFFD8B61C);       // D8B61C
  static const Color dark = Color(0xFF01161E);       // 01161E
  static const Color cyan = Color(0xFF2AB7CA);       // 2AB7CA
  static const Color light = Color(0xFFDCE0D9);      // DCE0D9
  static const Color mellow = Color(0xFFF3E37C);     // F3E37C

  // Aplicação (sem inventar cores novas; só combinando melhor)
  static const Color background = light; // fundo geral claro
  static const Color card = dark;        // cards principais escuros

  // Superfícies “claras” dentro do card escuro (inputs/resultados)
  static const Color surface = light;    // áreas internas claras

  // Primárias
  static const Color primaryBlue = blue;
  static const Color accentRed = red;
  static const Color secondaryCyan = cyan;
}
