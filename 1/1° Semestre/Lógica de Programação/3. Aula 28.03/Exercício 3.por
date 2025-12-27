/*VALORES IGUAIS/DIFERENTES: Crie um programa que deverá solicitar dois valores inteiros
quaisquer, o programa deverá verificar se os valores são iguais ou diferentes, e então deverá exibir
mensagens informando essa análise.*/

programa {
  funcao inicio() {
    inteiro Primeiro_Valor, Segundo_Valor

    escreva ("Informe o primeiro valor: \n")
    leia (Primeiro_Valor)
    escreva ("Informe o segundo valor: \n")
    leia (Segundo_Valor)

    se (Primeiro_Valor == Segundo_Valor){
      escreva ("Os valores são iguais!")
    }
    senao {
      escreva ("Os valores são diferentes!")
    }
  }
}
