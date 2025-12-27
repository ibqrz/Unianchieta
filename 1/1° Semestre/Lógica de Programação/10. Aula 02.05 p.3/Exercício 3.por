/*Crie uma aplicação que solicite do usuário 3 valores inteiros, para cada um
dos valores informados, imprima uma contagem que variará de 1 até o número informado, entre cada
contagem imprima o texto “Impressao contagem do valor X” (onde x corresponde a um dos números
informados). Por exemplo, se o usuário informar os inteiros 2, 4 e 3, deverá ser impresso: */

programa {
  funcao inicio() {
    inteiro valor_A, valor_B, valor_C, i = 1, j = 1, f = 1

    escreva("..::IMPRIMIR 3 CONTAGENS::..\n")
    escreva("\nInforme três valores inteiros: \n")
    leia(valor_A, valor_B, valor_C)

    escreva("\nImpressão contagem do valor ", valor_A, ": ")
    enquanto(valor_A >= i){
      escreva("\n", i)
      i++
    }
    escreva("\n")

    escreva("\nImpressão contagem do valor ", valor_B, ": ")
    enquanto(valor_B >= j){
      escreva("\n", j)
      j++
    }
    escreva("\n")

    escreva("\nImpresão contagem do valor ", valor_C, ": ")
    enquanto(valor_C >= f){
      escreva("\n", f)
      f++
    }
    escreva("\n")
  }
}
