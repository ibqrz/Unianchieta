/*Crie uma aplicação que percorra os valores em uma faixa de 1 a 20 e apresente
todos os valores ímpares existentes dentro desta faixa de valores. */

programa {
  funcao inicio() {
    inteiro i, Resto

    para(i = 1; i <= 20; i = i  + 1){
      Resto = (i % 2)
    
    se (Resto != 0){
      escreva ("Valor ímpar: ", i, "\n")
    } 
    }
  }
}
