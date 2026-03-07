import 'dart:math';
import 'package:flutter/material.dart';

import 'widgets/header_card.dart';
import 'package:calculadora_vazao/calculos/tipos_calculo.dart';

import 'widgets/input_card_vazao_diametro.dart';
import 'widgets/results_card_vazao_diametro.dart';

import 'widgets/input_card_velocidade.dart';
import 'widgets/results_card_velocidade.dart';

import 'widgets/input_card_pressao.dart';
import 'widgets/results_card_pressao.dart';

import 'widgets/input_card_perda_carga.dart';
import 'widgets/results_card_perda_carga.dart';

import 'widgets/input_card_ks.dart';
import 'widgets/results_card_ks.dart';

import 'widgets/input_card_npsh.dart';
import 'widgets/results_card_npsh.dart';

import 'widgets/input_card_potencia.dart';
import 'widgets/results_card_potencia.dart';


class FlowCalculatorPage extends StatefulWidget {
  const FlowCalculatorPage({super.key});

  @override
  State<FlowCalculatorPage> createState() => _FlowCalculatorPageState();
}

class _FlowCalculatorPageState extends State<FlowCalculatorPage> {
  // Forms separados (melhor pra não “misturar” validação)
  static const double g = 9.80665;
  static const double W_POR_CV = 735.49875; // 1 CV = 735,49875 W

  final _formVazao = GlobalKey<FormState>();
  final _formVel = GlobalKey<FormState>();

  // ====== Cálculo 1: Vazão e Diâmetros (Volume/Tempo) ======
  final _volumeController = TextEditingController();
  final _tempoController = TextEditingController();
  String _unidadeVolume = 'm³';
  String _unidadeTempo = 'h';
  String? _erroVazao;
  double? _q_m3s;

  // ====== Cálculo 2: Velocidade Média (Q e D) ======
  final _vazaoController = TextEditingController();
  final _diametroController = TextEditingController();
  String _unidadeVazao = 'm³/h';
  String _unidadeDiametro = 'mm';
  String? _erroVel;
  double? _v_mps;

  // ====== Cálculo 3: Conversão de Pressão ======

  final _formPressao = GlobalKey<FormState>();
  final _pressaoController = TextEditingController();
  String _unidadePressao = 'bar';
  String? _erroPressao;
  double? _p_pa;

  final _formPerda = GlobalKey<FormState>();

  final _perdaVazaoController = TextEditingController();
  final _perdaDiametroController = TextEditingController();
  final _perdaComprimentoController = TextEditingController();
  final _perdaMassaEspController = TextEditingController();
  final _perdaViscosidadeController = TextEditingController();

  String _perdaUnVazao = 'm³/h';
  String _perdaUnDiametro = 'mm';
  String _perdaUnMassaEsp = 'kg/m³';
  String _perdaUnVisc = 'cP';
  String _perdaMaterial = 'Aço carbono';

  String? _erroPerda;

  double? _perda_v;
  double? _perda_re;
  double? _perda_f;
  double? _perda_hf;
  double? _perda_dp_pa;
  double? _perda_dp_bar;


  final _formKs = GlobalKey<FormState>();

  final _ksVazaoController = TextEditingController();
  final _ksDiametroController = TextEditingController();
  final _ksMassaEspController = TextEditingController(); // opcional

  String _ksUnVazao = 'm³/h';
  String _ksUnDiametro = 'mm';
  String _ksUnMassaEsp = 'kg/m³';

  final _ksQtdCotovelo45Controller = TextEditingController();
  final _ksQtdCotovelo90Controller = TextEditingController();
  final _ksQtdCurva45Controller = TextEditingController();
  final _ksQtdCurva90Controller = TextEditingController();
  final _ksQtdEntradaController = TextEditingController();
  final _ksQtdSaidaController = TextEditingController();
  final _ksQtdValvulaGavetaController = TextEditingController();
  final _ksQtdValvulaGloboController = TextEditingController();
  final _ksQtdValvulaPeController = TextEditingController();
  final _ksQtdValvulaRetencaoController = TextEditingController();

  String? _erroKs;

  double? _ks_v;
  double? _ks_sumK;
  double? _ks_hloc;
  double? _ks_dp_pa;
  double? _ks_dp_bar;

  final _formNpsh = GlobalKey<FormState>();

  final _npshP1Controller = TextEditingController();
  final _npshPvController = TextEditingController();
  final _npshRhoController = TextEditingController();
  final _npshHsucController = TextEditingController();
  final _npshHfController = TextEditingController();

  String _npshUnP1 = 'bar';
  String _npshUnPv = 'bar';
  String _npshUnRho = 'kg/m³';

  String? _erroNpsh;
  double? _npsh_m;

  final _formPot = GlobalKey<FormState>();

  final _potRhoController = TextEditingController();
  final _potQController = TextEditingController();
  final _potHbController = TextEditingController();
  final _potEtaController = TextEditingController(); // opcional

  String _potUnRho = 'kg/m³';
  String _potUnQ = 'm³/h';
  String _potUnHb = 'm';

  String? _erroPot;

  double? _ph_w;
  double? _ph_kw;
  double? _peixo_w;
  double? _peixo_kw;
  double? _ph_cv;
  double? _peixo_cv;



  TipoCalculo _tipoCalculoSelecionado = TipoCalculo.vazaoDiametro;

  @override
  void dispose() {
    _volumeController.dispose();
    _tempoController.dispose();

    _vazaoController.dispose();
    _diametroController.dispose();

    _pressaoController.dispose();

    _perdaVazaoController.dispose();
    _perdaDiametroController.dispose();
    _perdaComprimentoController.dispose();
    _perdaMassaEspController.dispose();
    _perdaViscosidadeController.dispose();

    // ====== Cálculo 5 (Perda Localizada - Ks) ======
    _ksVazaoController.dispose();
    _ksDiametroController.dispose();
    _ksMassaEspController.dispose();

    _ksQtdCotovelo45Controller.dispose();
    _ksQtdCotovelo90Controller.dispose();
    _ksQtdCurva45Controller.dispose();
    _ksQtdCurva90Controller.dispose();
    _ksQtdEntradaController.dispose();
    _ksQtdSaidaController.dispose();
    _ksQtdValvulaGavetaController.dispose();
    _ksQtdValvulaGloboController.dispose();
    _ksQtdValvulaPeController.dispose();
    _ksQtdValvulaRetencaoController.dispose();

    _npshP1Controller.dispose();
    _npshPvController.dispose();
    _npshRhoController.dispose();
    _npshHsucController.dispose();
    _npshHfController.dispose();

    _potRhoController.dispose();
    _potQController.dispose();
    _potHbController.dispose();
    _potEtaController.dispose();


    super.dispose();
  }

  double _toDouble(String s) => double.parse(s.replaceAll(',', '.'));


  // ====== helpers cálculo 1 ======
  double _volumeToM3(double volume, String unidade) {
    return switch (unidade) {
      'm³' => volume,
      'L' => volume / 1000.0,
      _ => volume,
    };
  }

  double _tempoToS(double tempo, String unidade) {
    return switch (unidade) {
      's' => tempo,
      'min' => tempo * 60.0,
      'h' => tempo * 3600.0,
      _ => tempo,
    };
  }

  void _calcularVazao() {
    setState(() => _erroVazao = null);
    if (!_formVazao.currentState!.validate()) return;

    final volume = _toDouble(_volumeController.text.trim());
    final tempo = _toDouble(_tempoController.text.trim());

    final v_m3 = _volumeToM3(volume, _unidadeVolume);
    final t_s = _tempoToS(tempo, _unidadeTempo);

    if (t_s <= 0) {
      setState(() => _erroVazao = 'O tempo deve ser maior que zero.');
      return;
    }

    final q = v_m3 / t_s;
    if (q <= 0) {
      setState(() => _erroVazao = 'A vazão calculada ficou inválida (<= 0).');
      return;
    }

    setState(() => _q_m3s = q);
  }

  void _limparVazao() {
    _volumeController.clear();
    _tempoController.clear();
    setState(() {
      _unidadeVolume = 'm³';
      _unidadeTempo = 'h';
      _q_m3s = null;
      _erroVazao = null;
    });
    _formVazao.currentState?.reset();
  }

  // ====== helpers cálculo 2 ======
  double _vazaoToM3s(double q, String un) {
    return switch (un) {
      'm³/s' => q,
      'm³/min' => q / 60.0,
      'm³/h' => q / 3600.0,
      'L/s' => q / 1000.0,
      'L/min' => (q / 1000.0) / 60.0,
      'L/h' => (q / 1000.0) / 3600.0,
      _ => q / 3600.0,
    };
  }

  double _diametroToM(double d, String un) {
    return switch (un) {
      'mm' => d / 1000.0,
      'pol' => d * 0.0254,
      _ => d / 1000.0,
    };
  }

  double _hbToM(double hb, String un) {
    return switch (un) {
      'm' => hb,
      _ => hb, // se no futuro entrar 'ft', você trata aqui
    };
  }

  double _massaEspToKgM3(double rho, String un) {
    return switch (un) {
      'kg/m³' => rho,
      'g/cm³' => rho * 1000.0,
      _ => rho,
    };
  }

  double _viscToPaS(double mu, String un) {
    return switch (un) {
      'Pa·s' => mu,
      'cP' => mu * 0.001, // 1 cP = 1 mPa·s = 0,001 Pa·s
      _ => mu * 0.001,
    };
  }

  double _epsilonForMaterial(String material) {
    // rugosidade absoluta (m) - valores típicos
    // Aço carbono: 0,045 mm -> 4,5e-5 m
    // Inox: 0,015 mm -> 1,5e-5 m
    // Ferro fundido: 0,26 mm -> 2,6e-4 m
    // PVC: 0,0015 mm -> 1,5e-6 m
    // PEAD: 0,007 mm -> 7e-6 m
    return switch (material) {
      'Aço carbono' => 4.5e-5,
      'Aço inox' => 1.5e-5,
      'Ferro fundido' => 2.6e-4,
      'PVC' => 1.5e-6,
      'PEAD' => 7.0e-6,
      _ => 4.5e-5,
    };
  }


  void _calcularVelocidade() {
    setState(() => _erroVel = null);
    if (!_formVel.currentState!.validate()) return;

    final qIn = _toDouble(_vazaoController.text.trim());
    final dIn = _toDouble(_diametroController.text.trim());

    final q_m3s = _vazaoToM3s(qIn, _unidadeVazao);
    final d_m = _diametroToM(dIn, _unidadeDiametro);

    if (q_m3s <= 0) {
      setState(() => _erroVel = 'A vazão deve ser maior que zero.');
      return;
    }
    if (d_m <= 0) {
      setState(() => _erroVel = 'O diâmetro deve ser maior que zero.');
      return;
    }

    final area = pi * (d_m * d_m) / 4.0;
    final v = q_m3s / area;

    setState(() => _v_mps = v);
  }

  void _limparVelocidade() {
    _vazaoController.clear();
    _diametroController.clear();
    setState(() {
      _unidadeVazao = 'm³/h';
      _unidadeDiametro = 'mm';
      _v_mps = null;
      _erroVel = null;
    });
    _formVel.currentState?.reset();
  }

  void _trocarTipo(TipoCalculo novo) {
    setState(() {
      _tipoCalculoSelecionado = novo;

      // limpa tudo para não “levar” estado de um cálculo para o outro
      _erroVazao = null;
      _q_m3s = null;
      _erroVel = null;
      _v_mps = null;

      _volumeController.clear();
      _tempoController.clear();
      _vazaoController.clear();
      _diametroController.clear();

      _unidadeVolume = 'm³';
      _unidadeTempo = 'h';
      _unidadeVazao = 'm³/h';
      _unidadeDiametro = 'mm';

      _formVazao.currentState?.reset();
      _formVel.currentState?.reset();


      // calculo 3
      _erroPressao = null;
      _p_pa = null;
      _pressaoController.clear();
      _unidadePressao = 'bar';
      _formPressao.currentState?.reset();

      // calculo 4
      _erroPerda = null;
      _perda_v = null;
      _perda_re = null;
      _perda_f = null;
      _perda_hf = null;
      _perda_dp_pa = null;
      _perda_dp_bar = null;

      _perdaVazaoController.clear();
      _perdaDiametroController.clear();
      _perdaComprimentoController.clear();
      _perdaMassaEspController.clear();
      _perdaViscosidadeController.clear();

      _perdaUnVazao = 'm³/h';
      _perdaUnDiametro = 'mm';
      _perdaUnMassaEsp = 'kg/m³';
      _perdaUnVisc = 'cP';
      _perdaMaterial = 'Aço carbono';

      _formPerda.currentState?.reset();

      // calculo 5 (Ks)
      _erroKs = null;
      _ks_v = null;
      _ks_sumK = null;
      _ks_hloc = null;
      _ks_dp_pa = null;
      _ks_dp_bar = null;

      _ksVazaoController.clear();
      _ksDiametroController.clear();
      _ksMassaEspController.clear();

      _ksQtdCotovelo45Controller.clear();
      _ksQtdCotovelo90Controller.clear();
      _ksQtdCurva45Controller.clear();
      _ksQtdCurva90Controller.clear();
      _ksQtdEntradaController.clear();
      _ksQtdSaidaController.clear();
      _ksQtdValvulaGavetaController.clear();
      _ksQtdValvulaGloboController.clear();
      _ksQtdValvulaPeController.clear();
      _ksQtdValvulaRetencaoController.clear();

      _ksUnVazao = 'm³/h';
      _ksUnDiametro = 'mm';
      _ksUnMassaEsp = 'kg/m³';

      _formKs.currentState?.reset();

      // cálculo NPSH
      _erroNpsh = null;
      _npsh_m = null;

      _npshP1Controller.clear();
      _npshPvController.clear();
      _npshRhoController.clear();
      _npshHsucController.clear();
      _npshHfController.clear();

      _npshUnP1 = 'bar';
      _npshUnPv = 'bar';
      _npshUnRho = 'kg/m³';

      _formNpsh.currentState?.reset();


      // cálculo Potência
      _erroPot = null;

      _ph_w = null;
      _ph_kw = null;
      _ph_cv = null;

      _peixo_w = null;
      _peixo_kw = null;
      _peixo_cv = null;

      _potRhoController.clear();
      _potQController.clear();
      _potHbController.clear();
      _potEtaController.clear();

      _potUnRho = 'kg/m³';
      _potUnQ = 'm³/h';
      _potUnHb = 'm';

      _formPot.currentState?.reset();

    });
  }

  double _pressaoToPa(double p, String un) {
    return switch (un) {
      'Pa' => p,
      'kPa' => p * 1000.0,
      'MPa' => p * 1000000.0,
      'bar' => p * 100000.0,
      'psi' => p * 6894.757293168,
      'mmHg' => p * 133.322387415,
      'inHg' => p * 3386.389,
      'mca' => p * 9806.65,
      _ => p,
    };
  }


  // ====== helpers cálculo 3 ======

  void _calcularPressao() {
    setState(() => _erroPressao = null);
    if (!_formPressao.currentState!.validate()) return;

    final pIn = _toDouble(_pressaoController.text.trim());
    final pa = _pressaoToPa(pIn, _unidadePressao);

    if (pa <= 0) {
      setState(() => _erroPressao = 'A pressão deve ser maior que zero.');
      return;
    }

    setState(() => _p_pa = pa);
  }

  void _limparPressao() {
    _pressaoController.clear();
    setState(() {
      _unidadePressao = 'bar';
      _p_pa = null;
      _erroPressao = null;
    });
    _formPressao.currentState?.reset();
  }

  // ====== Cálculo 4: Perda de Carga Distribuída ======


  void _calcularPerda() {
    setState(() => _erroPerda = null);
    if (!_formPerda.currentState!.validate()) return;

    final qIn = _toDouble(_perdaVazaoController.text.trim());
    final dIn = _toDouble(_perdaDiametroController.text.trim());
    final l = _toDouble(_perdaComprimentoController.text.trim());
    final rhoIn = _toDouble(_perdaMassaEspController.text.trim());
    final muIn = _toDouble(_perdaViscosidadeController.text.trim());

    final q = _vazaoToM3s(qIn, _perdaUnVazao);
    final d = _diametroToM(dIn, _perdaUnDiametro);
    final rho = _massaEspToKgM3(rhoIn, _perdaUnMassaEsp);
    final mu = _viscToPaS(muIn, _perdaUnVisc);

    if (q <= 0 || d <= 0 || l <= 0 || rho <= 0 || mu <= 0) {
      setState(() => _erroPerda = 'Valores devem ser maiores que zero.');
      return;
    }


    final area = pi * d * d / 4.0;
    final v = q / area;

    final re = (rho * v * d) / mu;

    final eps = _epsilonForMaterial(_perdaMaterial);

    double f;
    if (re < 2300) {
      // laminar
      f = 64.0 / re;
    } else {
      // Swamee–Jain
      final term = (eps / (3.7 * d)) + (5.74 / pow(re, 0.9));
      final termSafe = term <= 0 ? 1e-12 : term;
      f = 0.25 / pow(log(termSafe) / ln10, 2);
    }

    final hf = f * (l / d) * (v * v) / (2 * g);
    final dpPa = rho * g * hf;
    final dpBar = dpPa / 100000.0;

    setState(() {
      _perda_v = v;
      _perda_re = re;
      _perda_f = f;
      _perda_hf = hf;
      _perda_dp_pa = dpPa;
      _perda_dp_bar = dpBar;
    });
  }

  void _limparPerda() {
    _perdaVazaoController.clear();
    _perdaDiametroController.clear();
    _perdaComprimentoController.clear();
    _perdaMassaEspController.clear();
    _perdaViscosidadeController.clear();

    setState(() {
      _perdaUnVazao = 'm³/h';
      _perdaUnDiametro = 'mm';
      _perdaUnMassaEsp = 'kg/m³';
      _perdaUnVisc = 'cP';
      _perdaMaterial = 'Aço carbono';

      _erroPerda = null;
      _perda_v = null;
      _perda_re = null;
      _perda_f = null;
      _perda_hf = null;
      _perda_dp_pa = null;
      _perda_dp_bar = null;
    });

    _formPerda.currentState?.reset();
  }
  void _calcularNpsh() {
    setState(() => _erroNpsh = null);
    if (!_formNpsh.currentState!.validate()) return;

    final p1In = _toDouble(_npshP1Controller.text.trim());
    final pvIn = _toDouble(_npshPvController.text.trim());
    final rhoIn = _toDouble(_npshRhoController.text.trim());
    final hsuc = _toDouble(_npshHsucController.text.trim());
    final hf = _toDouble(_npshHfController.text.trim());

    final p1Pa = _pressaoToPa(p1In, _npshUnP1);   // já existe
    final pvPa = _pressaoToPa(pvIn, _npshUnPv);   // já existe
    final rho = _massaEspToKgM3(rhoIn, _npshUnRho); // já existe

    if (p1Pa < 0) {
      setState(() => _erroNpsh = 'P1 deve ser ≥ 0 (pressão absoluta).');
      return;
    }
    if (pvPa <= 0) {
      setState(() => _erroNpsh = 'Pv deve ser > 0 (pressão absoluta).');
      return;
    }
    if (rho <= 0) {
      setState(() => _erroNpsh = 'ρ deve ser > 0.');
      return;
    }
    if (hf < 0) {
      setState(() => _erroNpsh = 'hf deve ser ≥ 0.');
      return;
    }

    final npsh = ((p1Pa - pvPa) / (rho * g)) - hsuc - hf;

    setState(() => _npsh_m = npsh);
  }

  void _limparNpsh() {
    _npshP1Controller.clear();
    _npshPvController.clear();
    _npshRhoController.clear();
    _npshHsucController.clear();
    _npshHfController.clear();

    setState(() {
      _npshUnP1 = 'bar';
      _npshUnPv = 'bar';
      _npshUnRho = 'kg/m³';
      _erroNpsh = null;
      _npsh_m = null;
    });

    _formNpsh.currentState?.reset();
  }

  int _toIntOrZero(String s) {
    final txt = (s).trim();
    if (txt.isEmpty) return 0;

    // aceita vírgula como separador decimal (ex.: "3,0")
    final normalized = txt.replaceAll(',', '.');

    final value = double.tryParse(normalized);
    if (value == null) {
      throw FormatException('Quantidade inválida');
    }
    if (value < 0) {
      throw FormatException('Quantidade não pode ser negativa');
    }

    return value.toInt();
  }

  // ====== Ks fixos (Perda Localizada) ======
  static const double _kCotovelo45 = 0.40;
  static const double _kCotovelo90 = 0.90;
  static const double _kCurva45 = 0.20;
  static const double _kCurva90 = 0.30;
  static const double _kEntrada = 0.50;
  static const double _kSaida = 1.00;
  static const double _kValvulaGaveta = 0.15;
  static const double _kValvulaGlobo = 10.0;
  static const double _kValvulaPe = 3.0;
  static const double _kValvulaRetencao = 2.0;

  void _calcularKs() {
    setState(() => _erroKs = null);
    if (!_formKs.currentState!.validate()) return;

    try {
      // Entradas hidráulicas
      final qIn = _toDouble(_ksVazaoController.text.trim());
      final dIn = _toDouble(_ksDiametroController.text.trim());

      final q = _vazaoToM3s(qIn, _ksUnVazao);
      final d = _diametroToM(dIn, _ksUnDiametro);

      if (q <= 0 || d <= 0) {
        setState(() =>
        _erroKs = 'Vazão e diâmetro devem ser maiores que zero.');
        return;
      }

      // Velocidade
      final area = pi * d * d / 4.0;
      final v = q / area;

      // Quantidades (vazio => 0)
      final nCotovelo45 = _toIntOrZero(_ksQtdCotovelo45Controller.text);
      final nCotovelo90 = _toIntOrZero(_ksQtdCotovelo90Controller.text);
      final nCurva45 = _toIntOrZero(_ksQtdCurva45Controller.text);
      final nCurva90 = _toIntOrZero(_ksQtdCurva90Controller.text);
      final nEntrada = _toIntOrZero(_ksQtdEntradaController.text);
      final nSaida = _toIntOrZero(_ksQtdSaidaController.text);
      final nGaveta = _toIntOrZero(_ksQtdValvulaGavetaController.text);
      final nGlobo = _toIntOrZero(_ksQtdValvulaGloboController.text);
      final nPe = _toIntOrZero(_ksQtdValvulaPeController.text);
      final nRet = _toIntOrZero(_ksQtdValvulaRetencaoController.text);

      // ΣKs
      final sumK =
          _kCotovelo45 * nCotovelo45 +
              _kCotovelo90 * nCotovelo90 +
              _kCurva45 * nCurva45 +
              _kCurva90 * nCurva90 +
              _kEntrada * nEntrada +
              _kSaida * nSaida +
              _kValvulaGaveta * nGaveta +
              _kValvulaGlobo * nGlobo +
              _kValvulaPe * nPe +
              _kValvulaRetencao * nRet;

      // Perda localizada (m)
      final hloc = sumK * (v * v) / (2 * g);

      // Massa específica (opcional - só para ΔP)
      final rhoTxt = _ksMassaEspController.text.trim();
      double? dpPa;
      double? dpBar;

      if (rhoTxt.isNotEmpty) {
        final rhoIn = _toDouble(rhoTxt);
        final rho = _massaEspToKgM3(rhoIn, _ksUnMassaEsp);

        if (rho <= 0) {
          setState(() =>
          _erroKs = 'A massa específica (ρ) deve ser maior que zero.');
          return;
        }

        dpPa = rho * g * hloc;
        dpBar = dpPa / 100000.0;
      }

      setState(() {
        _ks_v = v;
        _ks_sumK = sumK;
        _ks_hloc = hloc;
        _ks_dp_pa = dpPa;
        _ks_dp_bar = dpBar;
      });
    } on FormatException catch (e) {
      setState(() => _erroKs = e.message);
    } catch (_) {
      setState(() => _erroKs = 'Erro ao calcular. Verifique os campos.');
    }
  }

  void _calcularPotencia() {
    setState(() => _erroPot = null);
    if (!_formPot.currentState!.validate()) return;

    final rhoIn = _toDouble(_potRhoController.text.trim());
    final qIn = _toDouble(_potQController.text.trim());
    final hbIn = _toDouble(_potHbController.text.trim());

    final rho = _massaEspToKgM3(rhoIn, _potUnRho);
    final q = _vazaoToM3s(qIn, _potUnQ);
    final hb = _hbToM(hbIn, _potUnHb);

    if (rho <= 0 || q <= 0 || hb <= 0) {
      setState(() => _erroPot = 'Valores devem ser maiores que zero.');
      return;
    }

    // Potência hidráulica
    final ph = rho * g * q * hb; // W
    final phKw = ph / 1000.0;
    final phCv = ph / W_POR_CV;

    // Potência de eixo (opcional)
    double? peixo;
    double? peixoKw;
    double? peixoCv;

    final etaTxt = _potEtaController.text.trim();
    if (etaTxt.isNotEmpty) {
      final etaIn = _toDouble(etaTxt);

      // 70 => 70% ; 0,70 => fração
      final eta = etaIn > 1 ? (etaIn / 100.0) : etaIn;

      if (eta <= 0) {
        setState(() => _erroPot = 'Rendimento deve ser > 0.');
        return;
      }

      peixo = ph / eta;
      peixoKw = peixo / 1000.0;
      peixoCv = peixo / W_POR_CV;
    }

    setState(() {
      _ph_w = ph;
      _ph_kw = phKw;
      _ph_cv = phCv;

      _peixo_w = peixo;
      _peixo_kw = peixoKw;
      _peixo_cv = peixoCv;
    });
  }

  void _limparPotencia() {
    _potRhoController.clear();
    _potQController.clear();
    _potHbController.clear();
    _potEtaController.clear();

    setState(() {
      _potUnRho = 'kg/m³';
      _potUnQ = 'm³/h';
      _potUnHb = 'm';

      _erroPot = null;

      _ph_w = null;
      _ph_kw = null;
      _ph_cv = null;

      _peixo_w = null;
      _peixo_kw = null;
      _peixo_cv = null;
    });

    _formPot.currentState?.reset();
  }

  void _limparKs() {
    _ksVazaoController.clear();
    _ksDiametroController.clear();
    _ksMassaEspController.clear();

    _ksQtdCotovelo45Controller.clear();
    _ksQtdCotovelo90Controller.clear();
    _ksQtdCurva45Controller.clear();
    _ksQtdCurva90Controller.clear();
    _ksQtdEntradaController.clear();
    _ksQtdSaidaController.clear();
    _ksQtdValvulaGavetaController.clear();
    _ksQtdValvulaGloboController.clear();
    _ksQtdValvulaPeController.clear();
    _ksQtdValvulaRetencaoController.clear();

    setState(() {
      _ksUnVazao = 'm³/h';
      _ksUnDiametro = 'mm';
      _ksUnMassaEsp = 'kg/m³';

      _erroKs = null;
      _ks_v = null;
      _ks_sumK = null;
      _ks_hloc = null;
      _ks_dp_pa = null;
      _ks_dp_bar = null;
    });

    _formKs.currentState?.reset();
  }


  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 32),
      keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
      children: [
        const HeaderCard(),
        const SizedBox(height: 16),

        DropdownButtonFormField<TipoCalculo>(
          value: _tipoCalculoSelecionado,
          isExpanded: true, // ✅ evita estouro horizontal
          decoration: const InputDecoration(
            labelText: "Selecione a Função Desejada:",
            border: OutlineInputBorder(),
          ),
          items: TipoCalculo.values.map((tipo) {
            return DropdownMenuItem<TipoCalculo>(
              value: tipo,
              child: Text(
                tipo.label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis, // ✅ corta texto grande
              ),
            );
          }).toList(),
          onChanged: (novo) {
            if (novo == null) return;
            _trocarTipo(novo);
          },
        ),


        const SizedBox(height: 16),

        // ====== CONTEÚDO DINÂMICO ======
        if (_tipoCalculoSelecionado == TipoCalculo.vazaoDiametro) ...[
          InputCardVazaoDiametro(
            theme: theme,
            formKey: _formVazao,
            volumeController: _volumeController,
            tempoController: _tempoController,
            unidadeVolume: _unidadeVolume,
            unidadeTempo: _unidadeTempo,
            onChangedUnidadeVolume: (v) => setState(() => _unidadeVolume = v),
            onChangedUnidadeTempo: (v) => setState(() => _unidadeTempo = v),
            erro: _erroVazao,
            onCalcular: _calcularVazao,
            onLimpar: _limparVazao,
          ),
          const SizedBox(height: 16),
          ResultsCardVazaoDiametro(  theme: theme,
              qM3s: _q_m3s,
              volumeTexto: _volumeController.text,
              tempoTexto: _tempoController.text,
              unidadeVolume: _unidadeVolume,
              unidadeTempo: _unidadeTempo),

        ] else if (_tipoCalculoSelecionado == TipoCalculo.velocidadeMedia) ...[
            InputCardVelocidade(
              theme: theme,
              formKey: _formVel,
              vazaoController: _vazaoController,
              diametroController: _diametroController,
              unidadeVazao: _unidadeVazao,
              unidadeDiametro: _unidadeDiametro,
              onChangedUnidadeVazao: (v) => setState(() => _unidadeVazao = v),
              onChangedUnidadeDiametro: (v) =>
                  setState(() => _unidadeDiametro = v),
              erro: _erroVel,
              onCalcular: _calcularVelocidade,
              onLimpar: _limparVelocidade,
            ),
            const SizedBox(height: 16),

            ResultsCardVelocidade(
              theme: theme,
              vMps: _v_mps,
              vazaoTexto: _vazaoController.text,
              unidadeVazao: _unidadeVazao,
              diametroTexto: _diametroController.text,
              unidadeDiametro: _unidadeDiametro,
            ),

          ] else if (_tipoCalculoSelecionado == TipoCalculo.pressao) ...[
              InputCardPressao(
                theme: theme,
                formKey: _formPressao,
                pressaoController: _pressaoController,
                unidadePressao: _unidadePressao,
                onChangedUnidadePressao: (v) =>
                    setState(() => _unidadePressao = v),
                erro: _erroPressao,
                onCalcular: _calcularPressao,
                onLimpar: _limparPressao,
              ),
              const SizedBox(height: 16),


            ResultsCardPressao(
              theme: theme,
              p_pa: _p_pa,
              pressaoTexto: _pressaoController.text,
              unidadePressao: _unidadePressao,
            ),

            ]  else if (_tipoCalculoSelecionado == TipoCalculo.potencia) ...[
          InputCardPotencia(
            theme: theme,
            formKey: _formPot,
            rhoController: _potRhoController,
            unRho: _potUnRho,
            onChangedUnRho: (v) => setState(() => _potUnRho = v),
            qController: _potQController,
            unQ: _potUnQ,
            onChangedUnQ: (v) => setState(() => _potUnQ = v),
            hbController: _potHbController,
            unHb: _potUnHb,
            onChangedUnHb: (v) => setState(() => _potUnHb = v),
            etaController: _potEtaController,
            erro: _erroPot,
            onCalcular: _calcularPotencia,
            onLimpar: _limparPotencia,
          ),
          const SizedBox(height: 16),

          ResultsCardPotencia(
            theme: theme,
            phW: _ph_w,
            phKw: _ph_kw,
            phCv: _ph_cv,
            peixoW: _peixo_w,
            peixoKw: _peixo_kw,
            peixoCv: _peixo_cv,

            rhoTexto: _potRhoController.text,
            unRho: _potUnRho,

            qTexto: _potQController.text,
            unQ: _potUnQ,

            hbTexto: _potHbController.text,
            unHb: _potUnHb,

            etaTexto: _potEtaController.text,
          ),

          ] else if (_tipoCalculoSelecionado == TipoCalculo.npshDisponivel) ...[
          InputCardNpsh(
            theme: theme,
            formKey: _formNpsh,

            p1Controller: _npshP1Controller,
            unP1: _npshUnP1,
            onChangedUnP1: (v) => setState(() => _npshUnP1 = v),

            pvController: _npshPvController,
            unPv: _npshUnPv,
            onChangedUnPv: (v) => setState(() => _npshUnPv = v),

            rhoController: _npshRhoController,
            unRho: _npshUnRho,
            onChangedUnRho: (v) => setState(() => _npshUnRho = v),

            hsucController: _npshHsucController,
            hfController: _npshHfController,

            erro: _erroNpsh,
            onCalcular: _calcularNpsh,
            onLimpar: _limparNpsh,
          ),
          const SizedBox(height: 16),


          ResultsCardNpsh(
            theme: theme,
            npshDisponivelM: _npsh_m,

            p1Texto: _npshP1Controller.text,
            unP1: _npshUnP1,

            pvTexto: _npshPvController.text,
            unPv: _npshUnPv,

            rhoTexto: _npshRhoController.text,
            unRho: _npshUnRho,

            hsucTexto: _npshHsucController.text,
            hfTexto: _npshHfController.text,
          ),

              ] else if (_tipoCalculoSelecionado == TipoCalculo.ks) ...[
            InputCardKs(
              theme: theme,
              formKey: _formKs,

              vazaoController: _ksVazaoController,
              unidadeVazao: _ksUnVazao,
              onChangedUnidadeVazao: (v) => setState(() => _ksUnVazao = v),

              diametroController: _ksDiametroController,
              unidadeDiametro: _ksUnDiametro,
              onChangedUnidadeDiametro: (v) =>
                  setState(() => _ksUnDiametro = v),

              massaEspecificaController: _ksMassaEspController,
              unidadeMassaEspecifica: _ksUnMassaEsp,
              onChangedUnidadeMassaEspecifica: (v) =>
                  setState(() => _ksUnMassaEsp = v),

              qtdCotovelo45Controller: _ksQtdCotovelo45Controller,
              qtdCotovelo90Controller: _ksQtdCotovelo90Controller,
              qtdCurva45Controller: _ksQtdCurva45Controller,
              qtdCurva90Controller: _ksQtdCurva90Controller,
              qtdEntradaController: _ksQtdEntradaController,
              qtdSaidaController: _ksQtdSaidaController,
              qtdValvulaGavetaController: _ksQtdValvulaGavetaController,
              qtdValvulaGloboController: _ksQtdValvulaGloboController,
              qtdValvulaPeController: _ksQtdValvulaPeController,
              qtdValvulaRetencaoController: _ksQtdValvulaRetencaoController,

              erro: _erroKs,
              onCalcular: _calcularKs,
              onLimpar: _limparKs,
            ),
            const SizedBox(height: 16),
            ResultsCardKs(
              theme: theme,
              vMps: _ks_v,
              sumK: _ks_sumK,
              hLoc: _ks_hloc,
              dpPa: _ks_dp_pa,
              dpBar: _ks_dp_bar,

              // ENTRADAS (para imprimir no PDF igual à tela)
              vazaoTexto: _ksVazaoController.text,
              unVazao: _ksUnVazao,
              diametroTexto: _ksDiametroController.text,
              unDiametro: _ksUnDiametro,
              rhoTexto: _ksMassaEspController.text,
              unRho: _ksUnMassaEsp,

              // Itens (quantidades)
              qtdCotovelo45Texto: _ksQtdCotovelo45Controller.text.trim().isEmpty ? "0" : _ksQtdCotovelo45Controller.text.trim(),
              qtdCotovelo90Texto: _ksQtdCotovelo90Controller.text.trim().isEmpty ? "0" : _ksQtdCotovelo90Controller.text.trim(),
              qtdCurva45Texto: _ksQtdCurva45Controller.text.trim().isEmpty ? "0" : _ksQtdCurva45Controller.text.trim(),
              qtdCurva90Texto: _ksQtdCurva90Controller.text.trim().isEmpty ? "0" : _ksQtdCurva90Controller.text.trim(),
              qtdEntradaTexto: _ksQtdEntradaController.text.trim().isEmpty ? "0" : _ksQtdEntradaController.text.trim(),
              qtdSaidaTexto: _ksQtdSaidaController.text.trim().isEmpty ? "0" : _ksQtdSaidaController.text.trim(),
              qtdValvulaGavetaTexto: _ksQtdValvulaGavetaController.text.trim().isEmpty ? "0" : _ksQtdValvulaGavetaController.text.trim(),
              qtdValvulaGloboTexto: _ksQtdValvulaGloboController.text.trim().isEmpty ? "0" : _ksQtdValvulaGloboController.text.trim(),
              qtdValvulaPeTexto: _ksQtdValvulaPeController.text.trim().isEmpty ? "0" : _ksQtdValvulaPeController.text.trim(),
              qtdValvulaRetencaoTexto: _ksQtdValvulaRetencaoController.text.trim().isEmpty ? "0" : _ksQtdValvulaRetencaoController.text.trim(),


            ),

          ] else
                ...[
                  // ====== Perda Distribuída ======
                  InputCardPerdaCarga(
                    theme: theme,
                    formKey: _formPerda,
                    vazaoController: _perdaVazaoController,
                    unidadeVazao: _perdaUnVazao,
                    onChangedUnidadeVazao: (v) =>
                        setState(() => _perdaUnVazao = v),

                    diametroController: _perdaDiametroController,
                    unidadeDiametro: _perdaUnDiametro,
                    onChangedUnidadeDiametro: (v) =>
                        setState(() => _perdaUnDiametro = v),

                    comprimentoController: _perdaComprimentoController,

                    material: _perdaMaterial,
                    onChangedMaterial: (v) =>
                        setState(() => _perdaMaterial = v),

                    massaEspecificaController: _perdaMassaEspController,
                    unidadeMassaEspecifica: _perdaUnMassaEsp,
                    onChangedUnidadeMassaEspecifica: (v) =>
                        setState(() => _perdaUnMassaEsp = v),

                    viscosidadeController: _perdaViscosidadeController,
                    unidadeViscosidade: _perdaUnVisc,
                    onChangedUnidadeViscosidade: (v) =>
                        setState(() => _perdaUnVisc = v),

                    erro: _erroPerda,
                    onCalcular: _calcularPerda,
                    onLimpar: _limparPerda,
                  ),
                  const SizedBox(height: 16),
                  ResultsCardPerdaCarga(
                    theme: theme,
                    vMps: _perda_v,
                    re: _perda_re,
                    f: _perda_f,
                    hf: _perda_hf,
                    dpPa: _perda_dp_pa,
                    dpBar: _perda_dp_bar,

                    vazaoTexto: _perdaVazaoController.text,
                    unVazao: _perdaUnVazao,

                    diametroTexto: _perdaDiametroController.text,
                    unDiametro: _perdaUnDiametro,

                    comprimentoTexto: _perdaComprimentoController.text,
                    materialTexto: _perdaMaterial,

                    rhoTexto: _perdaMassaEspController.text,
                    unRho: _perdaUnMassaEsp,

                    viscosidadeTexto: _perdaViscosidadeController.text,
                    unViscosidade: _perdaUnVisc,
                  ),
                ],
      ],
    );
  }
}