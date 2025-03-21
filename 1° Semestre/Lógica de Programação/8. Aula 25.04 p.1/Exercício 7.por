/*Crie um programa que realize a soma de todos os fatoriais
dos valores ímpares entre 1 e 20, no final o programa deverá apresentar a soma e número de valores
ímpares. */

programa {
  funcao inicio() {
    inteiro i = 1, fat = 1, soma = 0

    escreva("..::FATORIAIS DOS NÚMEROS ÍMPARES NO INTERVALO DE 1 A 20:::..\n")

    enquanto(i <= 20){
        fat = i * fat
      se(i % 2 != 0){
        soma = fat + soma 
        escreva(i,"! = ", fat, "\n")
        }
      i++
      }
    escreva("\nA soma dos fatoriais dos valores ímpares entre 1 e 20 é: \n", soma, "\n")
  }
}
