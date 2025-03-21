/*VERIFICAR SE (A + B) > C: Crie um programa que solicite três valores inteiros, o programa deverá
verificar se a soma dos dois primeiros valores é maior que o terceiro valor e então apresentar
mensagens informando tal análise*/

programa {
  funcao inicio() {
    inteiro ValorA, ValorB, ValorC, Soma

    escreva ("::VERIFIQUE SE A SOMA DOS VALORES DE A E B É MAIOR QUE O VALOR DE C:: \n")
    escreva ("\nDigite, respectivamente, o valor de A, B e C: \n")
    leia (ValorA, ValorB, ValorC)

    Soma = ValorA + ValorB

    se  (Soma > ValorC) {
      escreva ("A soma dos valores de A e B é maior que C")
    }
    senao {
      escreva ("A soma dos valores de A e B é menor que C")
    }
  
  }
}
