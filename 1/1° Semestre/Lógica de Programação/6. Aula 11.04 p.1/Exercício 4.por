/*Crie uma aplicação que percorra os valores na faixa de 1 a 500 e que no final apresente
a soma de todos os valores pares existentes dentro da faixa percorrida. */

programa {
  funcao inicio() {
    inteiro i, Resto

    para(i = 1; i <= 500; i = i  + 1){
      Resto = (i % 2)
    
    se (Resto == 0){
      escreva ("Valor par: ", i, "\n")
    } 
    }
  }
}
