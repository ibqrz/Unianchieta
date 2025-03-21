/*) APRESENTAR POSITIVO: Ler um valor numérico inteiro positivo ou negativo e apresentar o valor
lido como sendo um valor positivo, ou seja, se o valor lido for menor ou igual a zero, ele deve ser
multiplicado por -1.*/

programa {
  funcao inicio() {
    inteiro Valor_Informado, Valor_Transformado

    escreva ("Informe um valor: \n")
    leia (Valor_Informado)

    se (Valor_Informado <= 0){

      Valor_Transformado = Valor_Informado * -1

      escreva ("Valor lido transformado em positivo: \n", Valor_Transformado)
    }
    senao {
      escreva ("O valor já é positivo! \n")
    }
  }
}
