programa {
  funcao inicio() {
    
    real CustoMensal, CustoAnual, CustoMensalidade, CustoTransporte, CustoAlimentacao

    escreva ("::CALCULE OS VALORES DOS GASTOS MENSAIS E ANUAIS:: \n")
    escreva ("\nDigite, respectivamente, os valores gastos com a mensalidade, com o transporte e com a alimentação: \n")
    leia (CustoMensalidade, CustoTransporte, CustoAlimentacao)

    CustoMensal = CustoMensalidade + CustoTransporte + CustoAlimentacao
    CustoAnual = CustoMensal * 12

    escreva ("\nValor gasto mensalmente: \n", CustoMensal)
    escreva ("\nValor gasto anualmente: \n", CustoAnual)

  }
}
