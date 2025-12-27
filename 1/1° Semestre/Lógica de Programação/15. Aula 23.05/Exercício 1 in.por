/*Crie um programa que se utiliza de uma matriz capaz de armazenar 3660 registros
ou mais (não pode passar de 3700), esta matriz irá guardar números correspondente aos números dos
dias do ano (números de 1 a 366), para manipular essa matriz utilize o MENU baixo.
MANIPULANDO DIAS DO ANO
1. Carregar aleatório 1 – 366 (deverá preencher totalmente a matriz sorteando valores aleatórios entre
1 e 366)
2. Imprimir dias (deverá exibir na tela o endereço de cada posição e valor contido)
3. Imprimir linha X (deverá solicitar do usuário o número de uma linha específica e então imprimir
todos os valores desta linha, este método deverá verificar se o número da linha fornecido existe na
matriz, caso não exista deverá exibir uma mensagem informando que o número não existe, por
exemplo, se o usuário informar o número -1)
4. Imprimir coluna Y (deverá fazer o mesmo do item 3 mas para coluna)
5. Maior soma Linha X ou Coluna Y (deverá solicitar o número de uma linha e coluna (que deverão ser
validados), com base nestas informações deverá realizar a soma dos valores contidos na Linha X e
também da Coluna Y e verificar qual soma é maior, e após isso, deverá exibir quem tem a maior soma
de valores).
6. Número de repetidos e soma de X (deverá solicitar um número do usuário, baseado neste percorrer
a matriz e contar e somar todos os números iguais contidos na matriz, no final do processamento
deverá exibir o resultado)*/

programa {
  inclua biblioteca Util --> aleatorio
  funcao inicio() {
    inteiro menu, matriz[2][3], i = 0, j = 0, posCol, posLin, somaLin = 0, somaCol = 0, maior = 0
    
    enquanto(menu != 9){
      escreva("==================================\n")
      escreva("..::MANIPULANDO DIAS DO ANO::..\n")
      escreva("1. Carregar aleatório 1 a 366\n") 
      escreva("2. Imprimir dias\n") 
      escreva("3. Imprimir linha X\n") 
      escreva("4. Imprimir coluna Y\n") 
      escreva("5. Maior soma Linha X ou Coluna Y\n") 
      escreva("6. Número de repetidos e soma de X\n") 
      leia(menu)

      se(menu == 1){
        limpa()
        para(i = 0; i < 2; i++){
          para(j = 0; j < 3; j++){
            matriz[i][j] = aleatorio.sorteia(1, 366)
          }
        }
        escreva("\nNúmeros sorteados...\n")
        escreva("\n")
      }
      se(menu == 2){
        limpa()
        escreva("\nDias: \n")
        para(i = 0; i < 2; i++){
          para(j = 0; j < 3; j++){
            escreva(i+1, " X ", j+1, " = ", matriz[i][j], "\n")
          }
        }
        escreva("\n")
      }
      se(menu == 3){
        limpa()
        escreva("\nInforme uma linha: ")
        leia(posLin)
        escreva("\n")
        para(i = 0; i < 2; i++){
          para(j = 0; j < 3; j++){
            se((posLin - 1) == j){
              escreva("Linha ", posLin, ": ", matriz[i][posLin - 1], "\n")
            }
          }
        }
        escreva("\n")
      }
      se(menu == 4){
        limpa()
        escreva("\nInforme uma coluna: ")
        leia(posCol)
        escreva("\n")
        para(i = 0; i < 2; i++){
          para(j = 0; j < 3; j++){
            se((posCol - 1) == j){
              escreva("Linha ", posCol, ": ", matriz[posCol - 1][j], "\n")
            }
          }
        }
        escreva("\n")
      }
      //não funciona ainda
      se(menu == 5){
        limpa()
        escreva("\nInforme uma coluna: ")
        leia(posCol)
        escreva("\nInforme uma linha: ")
        leia(posLin)
        escreva("\n")
        para(i = 0; i < 2; i++){
          para(j = 0; j < 3; j++){
            se((posCol - 1) == i e (posLin - 1) == j){
              somaLin = somaLin + matriz[i][posLin - 1]
              somaCol = somaCol + matriz[posCol - 1][j]
              se(somaLin > somaCol){
                escreva("A soma da linha ", posLin, " é maior que a da coluna ", posCol, "\n")
              }
              senao{
                escreva("A soma da coluna ", posCol, " é maior que a da linha ", posLin, "\n")
              }
            }
          }
        }
        escreva("\n")
      }
    }
  }
}
