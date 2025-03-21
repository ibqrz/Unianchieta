/*Crie uma aplicação baseada na Q3, a única alteração é que
nesta versão os valores impressos deverão serem exibidos em ordem decrescente. Dica: É possível
utilizar o comando PARA (FOR) com decremento ao invés de incremento e iniciar a variável de controle
em um número maior.  */

programa {
  funcao inicio() {
    inteiro valor_A, valor_B, valor_C

    escreva("..::IMPRIMIR 3 CONTAGENS DECRESCENTE::..\n")
    escreva("\nInforme três valores inteiros: \n")
    leia(valor_A, valor_B, valor_C)

    escreva("\nImpressão contagem do valor ", valor_A, ": ")
    enquanto(valor_A >= 1){
      escreva("\n", valor_A)
      valor_A--
    }
    escreva("\n")

    escreva("\nImpressão contagem do valor ", valor_B, ": ")
    enquanto(valor_B >= 1){
      escreva("\n", valor_B)
      valor_B--
    }
    escreva("\n")

    escreva("\nImpresão contagem do valor ", valor_C, ": ")
    enquanto(valor_C >= 1){
      escreva("\n", valor_C)
      valor_C--
    }
    escreva("\n")
  }
}
