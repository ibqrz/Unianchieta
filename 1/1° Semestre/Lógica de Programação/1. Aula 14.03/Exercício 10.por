programa {
  funcao inicio() {
    
  real ValorParcelaAtraso, ValorParecelaReal, Juros

  escreva ("::CALCULE A PARCELA EM ATRASO COM JUROS:: \n")
  escreva ("\nDigite o valor da parcela real: \n")
  leia (ValorParecelaReal)
  escreva ("\nDigite o valor dos juros: \n")
  leia (Juros)

  ValorParcelaAtraso = ValorParecelaReal + ((ValorParecelaReal * Juros)/ 100)

  escreva ("\nValor da parcela em atraso: \n", ValorParcelaAtraso)

  }
}
