/*Escreva uma aplicação de console que
corresponderá a uma calculadora simples, todos as operações devem ser executadas através de
rotinas/métodos que serão invocados a partir de alguma das opções do menu descrito abaixo.
Observação: A aplicação abaixo deverá solicitar um ou dois valores do usuário de acordo com a opção
do menu utilizada.
CALCULADORA
1 - Somar
2 - Subtrair
3 - Multiplicar
4 - Dividir
5 - Quadrado
6 - Raiz quadrada (pesquisar como fazer)
9 - Sair. */

programa {
  inclua biblioteca Matematica --> mat
  
  funcao real somar(real valor1, real valor2){
    real valor3 = 0 
    valor3 = valor1 + valor2
    retorne valor3
  }

  funcao real subtrair(real valor1, real valor2){
    retorne (valor1 - valor2)
  }

  funcao real multiplicar(real valor1, real valor2){
    retorne (valor1 * valor2)
  }

  funcao real dividir(real valor1, real valor2){
    retorne (valor1 / valor2)
  }

  funcao real quadrado(real valor1){
    retorne mat.potencia(valor1, 2)
  }

  funcao real raiz(real valor1){
    retorne mat.raiz(valor1, 2)
  }
  
  funcao inicio() {
    real menu, valorA, valorB, valorTotal

    enquanto(menu != 9){
      escreva("..::CALCULADORA SIMPLES::..\n")
      escreva("1. Somar\n")
      escreva("2. Subtrair\n")
      escreva("3. Multiplicar\n")
      escreva("4. Dividir\n")
      escreva("5. Quadrado\n")
      escreva("6. Raiz quadrada\n")
      escreva("9. SAIR\n")
      leia(menu)

      se(menu == 1){
        limpa()
        valorA = 0
        valorB = 0
        valorTotal = 0
        escreva("\nSomar: \n")
        leia(valorA, valorB)
        valorTotal = somar(valorA, valorB)
        escreva("\nResultado: ", valorTotal, "\n")
        escreva("\n")
      }
      se(menu == 2){
        valorA = 0
        valorB = 0
        valorTotal = 0
        limpa()
        escreva("\nSubtrair: \n")
        leia(valorA, valorB)
        valorTotal = subtrair(valorA, valorB)
        escreva("\nResultado: ", valorTotal, "\n")
        escreva("\n")
      }
      se(menu == 3){
        valorA = 0
        valorB = 0
        valorTotal = 0
        limpa()
        escreva("\nMultiplicar: \n")
        leia(valorA, valorB)
        valorTotal = multiplicar(valorA, valorB)
        escreva("\nResultado: ", valorTotal, "\n")
        escreva("\n")
      }
      se(menu == 4){
        valorA = 0
        valorB = 0
        valorTotal = 0
        limpa()
        escreva("\nDividir: \n")
        leia(valorA, valorB)
        valorTotal = dividir(valorA, valorB)
        escreva("\nResultado: ", valorTotal, "\n")
        escreva("\n")
      }
      se(menu == 5){
        valorA = 0
        valorTotal = 0
        limpa()
        escreva("\nQuadrado: \n")
        leia(valorA)
        valorTotal = quadrado(valorA)
        escreva("\nResultado: ", valorTotal, "\n")
        escreva("\n")
      }
      se(menu == 6){
        valorA = 0
        valorTotal = 0
        limpa()
        escreva("\nRaiz quadrada: \n")
        leia(valorA)
        valorTotal = raiz(valorA)
        escreva("\nResultado: ", valorTotal, "\n")
        escreva("\n")
      }
    }
  }
}
