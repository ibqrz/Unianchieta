/*PAR/ÍMPAR: Crie um programa que solicite do usuário um determinado valor inteiro, o programa
deverá verificar se o valor fornecido é um valor par ou ímpar (pesquise sobre como identificar se
um valor é par ou ímpar). */


programa {
  funcao inicio() {
    inteiro Valor_Inteiro

    escreva ("Informe o valor: \n")
    leia (Valor_Inteiro)

    se (Valor_Inteiro%2 == 0){
      escreva ("O valor é par!")
    }
    senao {
      escreva ("O valor é ímpar!")
    }
  }
}
