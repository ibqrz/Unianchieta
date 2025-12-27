/*Crie um programa que apresente como resultado o valor de uma potência de uma
base qualquer elevada a um expoente qualquer, ou seja, B^E, em que B é o valor da BASE e E o valor do
EXPOENTE. Os valores da base e do expoente devem ser fornecidos pelo usuário. Dica: Inicie com
valore de base e expoente baixos, como por exemplo base 3 e expoente 4, 34 = 81. */

programa {
  inclua biblioteca Matematica -->mat

  funcao inicio() {
    real Base, Expoente, Potencia 

    escreva ("Informe, respectivamente, os valores da base e do exponente da pontêcia: \n")
    leia (Base, Expoente)

    Potencia = mat.potencia(Base, Expoente)

    escreva("\nO valor da potêcia é: \n", Potencia)
  }
}
