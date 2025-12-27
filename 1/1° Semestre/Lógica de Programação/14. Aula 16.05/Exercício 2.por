/*Escreva uma aplicação de console
que corresponderá a um sistema responsável pelo cálculo da área de figuras geométricas, todos as
operações devem ser executadas através de rotinas/métodos que serão invocados a partir de alguma
das opções do menu descrito abaixo. Observação: A aplicação abaixo deverá solicitar do usuário os
parâmetros necessários para realizar o cálculo das áreas das figuras geométricas.
AREAS
1 – Retângulo
2 – Triângulo
3 – Quadrado
4 – Círculo
5 – Paralelepípedo
6 – Losango
7 – Cone
8 – Trapézio
9 – Sair */

programa {
  inclua biblioteca Matematica --> mat
  
  funcao real retangulo(real valor1, real valor2){
    retorne valor1 * valor2
  }

  funcao real triangulo(real valor1, real valor2){
    retorne ((valor1 * valor2) / 2)
  }

  funcao real quadrado(real valor1){
    retorne mat.potencia(valor1, 2)
  }

  funcao real circulo(real valor1){
    retorne (3.14 * mat.potencia(valor1, 2))
  }

  funcao real paralelepipedo(real valor1, real valor2, real valor3){
    retorne ((2 * valor1 * valor2) + (2 * valor1 * valor3) + (2 * valor2 * valor3))
  }

  funcao real losango(real valor1, real valor2){
    retorne ((valor1 * valor2) / 2)
  }

  funcao real cone(real valor1, real valor2){
    retorne (3.14 * valor1 * (valor1 + valor2))
  } 

  funcao real trapezio(real valor1, real valor2, real valor3){
    retorne (((valor1 + valor2) * valor3) / 2)
  }
  
  funcao inicio() {
    real menu, valorA, valorB, valorC, valorTotal

    enquanto(menu != 9){
      escreva("  ..::ÁREAS::..\n")
      escreva("1. Retângulo\n")
      escreva("2. Triângulo\n")
      escreva("3. Quadrado\n")
      escreva("4. Círculo\n")
      escreva("5. Paralelepípedo\n")
      escreva("6. Losango\n")
      escreva("7. Cone\n")
      escreva("8. Trapézio\n")
      escreva("9. Sair\n")
      leia(menu)

      se(menu == 1){
        limpa()
        valorA = 0
        valorB = 0
        valorTotal = 0
        escreva("\nRetângulo: \n")
        escreva("Base: ")
        leia(valorA)
        escreva("Altura: ")
        leia(valorB)
        valorTotal = retangulo(valorA, valorB)
        escreva("\nResultado: ", valorTotal, "\n")
        escreva("\n")
      }
      se(menu == 2){
        limpa()
        valorA = 0
        valorB = 0
        valorTotal = 0
        escreva("\nTriângulo: \n")
        escreva("Base: ")
        leia(valorA)
        escreva("Altura: ")
        leia(valorB)
        valorTotal = triangulo(valorA, valorB)
        escreva("\nResultado: ", valorTotal, "\n")
        escreva("\n")
      }
      se(menu == 3){
        limpa()
        valorA = 0
        valorB = 0
        valorTotal = 0
        escreva("\nQuadrado: \n")
        escreva("Lado: ")
        leia(valorA)
        valorTotal = quadrado(valorA)
        escreva("\nResultado: ", valorTotal, "\n")
        escreva("\n")
      }
      se(menu == 4){
        limpa()
        valorA = 0
        valorB = 0
        valorTotal = 0
        escreva("\nCículo: \n")
        escreva("Raio: ")
        leia(valorA)
        valorTotal = circulo(valorA)
        escreva("\nResultado: ", valorTotal, "\n")
        escreva("\n")
      }
      se(menu == 5){
        limpa()
        valorA = 0
        valorB = 0
        valorC = 0
        valorTotal = 0
        escreva("\nParalelepípedo: \n")
        escreva("Base: ")
        leia(valorA)
        escreva("Altura: ")
        leia(valorB)
        escreva("Comprimento: ")
        leia(valorC)
        valorTotal = paralelepipedo(valorA, valorB, valorC)
        escreva("\nResultado: ", valorTotal, "\n")
        escreva("\n")
      }
      se(menu == 6){
        limpa()
        valorA = 0
        valorB = 0
        valorTotal = 0
        escreva("\nLosango: \n")
        escreva("Diagonal maior: ")
        leia(valorA)
        escreva("Diagonal menor: ")
        leia(valorB)
        valorTotal = losango(valorA, valorB)
        escreva("\nResultado: ", valorTotal, "\n")
        escreva("\n")
      }
      se(menu == 7){
        limpa()
        valorA = 0
        valorB = 0
        valorTotal = 0
        escreva("\nCone: \n")
        escreva("Raio: ")
        leia(valorA)
        escreva("Geratriz: ")
        leia(valorB)
        valorTotal = cone(valorA, valorB)
        escreva("\nResultado: ", valorTotal, "\n")
        escreva("\n")
      }
      se(menu == 8){
        limpa()
        valorA = 0
        valorB = 0
        valorTotal = 0
        escreva("\nTrapézio: \n")
        escreva("Base maior: ")
        leia(valorA)
        escreva("Base menor: ")
        leia(valorB)
        escreva("Altura: ")
        leia(valorC)
        valorTotal = trapezio(valorA, valorB, valorC)
        escreva("\nResultado: ", valorTotal, "\n")
        escreva("\n")
      }
    }
  }
}
