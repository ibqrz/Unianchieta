/*Crie uma aplicação que exiba todos os números divisíveis por 4 que
estão entre a faixa de valores de 1 a 200.  */

programa {
  funcao inicio() {
    inteiro i, Resto

    para(i = 1; i <= 200; i = i  + 1){
      Resto = (i % 4)
    
    se (Resto == 0){
      escreva ("Valor divisível por 4: ", i, "\n")
    } 
    }
  }
}
