/*Crie um programa que efetua a leitura de 5 valores numéricos inteiros
informados pelo usuário, no final o programa deverá apresentar a soma dos fatoriais de cada um dos
valores informados pelo usuário. */

programa {
  funcao inicio() {
    inteiro valor_1, valor_2, valor_3, valor_4, valor_5, soma, fatorial_1 = 1, fatorial_2 = 1, fatorial_3 = 1, fatorial_4 = 1, fatorial_5 = 1

    escreva("Informe cinco valores inteiros: \n")
    leia(valor_1, valor_2, valor_3, valor_4, valor_5)

    enquanto(valor_1 > 0){
      fatorial_1 = valor_1 * fatorial_1
      valor_1--
    }
    enquanto(valor_2 > 0){
      fatorial_2 = valor_2 * fatorial_2
      valor_2--
    }
    enquanto(valor_3 > 0){
      fatorial_3 = valor_3 * fatorial_3
      valor_3--
    }
    enquanto(valor_4 > 0){
      fatorial_4 = valor_4 * fatorial_4
     valor_4--
    }
    enquanto(valor_5 > 0){
      fatorial_5 = valor_5 * fatorial_5
      valor_5--
    }

    soma = fatorial_1 + fatorial_2 + fatorial_3 + fatorial_4 + fatorial_5
    escreva("\nA soma dos fatoriais de cada um dos valores informados é: \n", soma, "\n")
  }
}
