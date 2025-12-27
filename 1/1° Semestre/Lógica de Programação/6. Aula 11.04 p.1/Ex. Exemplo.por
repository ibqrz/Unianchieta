/*Crie um programa que percorra de 1 até 20 e exiba todos os valores peres multiplicados por 4 e os valores ímpares multiplicados por 3 */

programa {
  funcao inicio() {
    inteiro i, Resto, ValorMultiplicado

    para(i = 1; i <= 20; i = i  +1){
      Resto = (i % 2)
    
    se (Resto == 0){
      ValorMultiplicado = i * 4

      escreva ("Par = ", i, " multiplicado por 4 é: ", ValorMultiplicado, "\n")
    } 
    
    senao {
      ValorMultiplicado = i * 3 

      escreva ("Ímpar = ", i, " multiplicado por 3 é: ", ValorMultiplicado, "\n")
    }

    }
  }
}
