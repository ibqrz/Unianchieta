/*VERIFICAR 4 VALORES DIVISÍVEL POR 2 E 3: Ler quatro valores numéricos inteiros e apresentar os
valores que são divisíveis por 2 e 3 (pesquise por: “como obter o resto de uma divisão por inteiros”).*/

programa {
  funcao inicio() {
    inteiro Valor1, Valor2, Valor3, Valor4

    escreva ("Digite quatro valores inteiros: \n")
    leia (Valor1, Valor2, Valor3, Valor4)

    se (Valor1%2 == 0){
      escreva ("\nO primeiro valor é divisivel por 2.\n")
    } 
    senao {
      escreva ("O primeiro valor não é divisível por 2.\n")
    }
    se (Valor1%3 == 0){
      escreva ("O primeiro valor é divisível por 3.\n")
    }
    senao {
      escreva ("O primeiro valor não é divisível por 3.\n")
    }

    se (Valor2%2 == 0){
      escreva ("\nO segundo valor é divisivel por 2.\n")
    } 
    senao {
      escreva ("\nO segundo valor não é divisível por 2.\n")
    }
    se (Valor2%3 == 0){
      escreva ("O segundo valor é divisível por 3.\n")
    }
    senao {
      escreva ("O segundo valor não é divisível por 3.\n")
    }

    se (Valor3%2 == 0){
      escreva ("\nO terceiro valor é divisivel por 2.\n")
    } 
    senao {
      escreva ("\nO terceiro valor não é divisível por 2.\n")
    }
    se (Valor3%3 == 0){
      escreva ("O terceiro valor é divisível por 3.\n")
    }
    senao {
      escreva ("O terceiro valor não é divisível por 3.\n")
    }

    se (Valor4%2 == 0){
      escreva ("\nO quarto valor é divisivel por 2.\n")
    } 
    senao {
      escreva ("\nO quarto valor não é divisível por 2.\n")
    }
    se (Valor4%3 == 0){
      escreva ("O quarto valor é divisível por 3.\n")
    }
    senao {
      escreva ("O quarto valor não é divisível por 3.\n")
    }
  }
}
