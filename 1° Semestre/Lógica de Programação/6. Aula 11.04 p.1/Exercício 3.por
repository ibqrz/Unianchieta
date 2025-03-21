/*Crie uma aplicação que percorra do número 1 ao número 100, ao final deverá
ser exibida a soma de todos os valores entre 1 e 100 (1+2+3+4+5+6+7+...97+98+97+100).*/

programa {
  funcao inicio() {
    inteiro SomaTotal = 0, i

    para(i = 1; i <= 100; i ++){
      SomaTotal = SomaTotal + i

    }

    escreva("A soma total dos valores de 1 à 100 é: \n", SomaTotal, "\n")

  }
}
