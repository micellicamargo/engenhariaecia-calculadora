enum TipoCalculo {
  vazaoDiametro,
  velocidadeMedia,
  pressao,
  perdaCargaDistribuida,
  ks,
  npshDisponivel,
  potencia, // <- novo

}

extension TipoCalculoX on TipoCalculo {
  String get label {
    switch (this) {
      case TipoCalculo.vazaoDiametro:
        return "Cálculo de Vazão e Diâmetros";
      case TipoCalculo.velocidadeMedia:
        return "Cálculo de Velocidade Média";
      case TipoCalculo.pressao:
        return "Conversão de Pressão";
      case TipoCalculo.perdaCargaDistribuida:
        return "Cálculo de Perda de Carga Distribuída";
      case TipoCalculo.ks:
        return "Cálculo de Perda de Carga Localizada (Ks)";
      case TipoCalculo.npshDisponivel:
        return "Cálculo de NPSH disponível";
      case TipoCalculo.potencia:
        return 'Cálculo de Potências Hidráulica e de Eixo';
    }
  }
}
