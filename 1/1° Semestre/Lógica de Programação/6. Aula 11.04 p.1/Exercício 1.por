/*Crie uma aplicação de percorra do número 15 ao número 50 e apresente o valor ao
quadrado de cada um dos valores entre 15 e 50.*/


programa {
  inclua biblioteca Matematica -->mat
  
  funcao inicio() {
    inteiro cont = 15, X = 15, Potencia

    enquanto (cont < 50){
      cont = X
      Potencia = mat.potencia(X, 2)
      
      escreva ("Valores de 15 a 50 ao quadrado: \n", Potencia, "\n")
      
      X = cont + 1
    }

  }
}
