/*Crie um programa que apresente os valores de conversão de graus Celsius em
Fahrenheit, de 10 em 10 graus, iniciando a contagem em 10 graus Celsius e finalizando em 100 graus
Celsius. O programa deverá apresentar os valores das duas temperaturas.  */

programa {
  funcao inicio() {
    real i = 10, Fahrenheit = 0

    para(i = 10; i <= 100; i = i + 10){
      
      Fahrenheit = i * 1.8 + 32
      
      escreva("\nFahrenheit: ", Fahrenheit, "\nCelsius: ", i, "\n")
    }
  }
}
