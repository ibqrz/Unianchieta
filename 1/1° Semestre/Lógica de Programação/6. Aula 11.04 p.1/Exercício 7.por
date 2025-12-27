/*Crie uma aplicação que apresenta o resultado das potências de 3, variando do expoente
0 até o expoente 15. Deve ser considerado que qualquer número elevado a zero é 1, e elevado a 1 é
ele próprio. Deverá ser apresentado, observando a seguinte definição: */


programa {
  inclua biblioteca Matematica -->mat
  
  funcao inicio() {
    inteiro cont = 0, Potencia

    enquanto (cont < 15){
     
      Potencia = mat.potencia(3, cont)
      
      escreva ("3^", cont, " = ", Potencia, "\n")
      
      cont = cont + 1
    }

  }
}
