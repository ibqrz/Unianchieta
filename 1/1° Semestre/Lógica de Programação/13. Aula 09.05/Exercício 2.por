/*Crie uma matriz capaz de armazenar 30 valores inteiros, baseado nesta matriz
implemente o menu abaixo, cada uma das opções do menu deverá executar uma ação sobre a matriz.
MENU – LINHAS X COLUNAS
1. Carregar usuário (deverá solicitar valores inteiros ao usuário e armazenar na matriz)
2. Carregar aleatório (deverá sortear valores aleatórios entre 0 e 50 e armazenar na matriz)
3. Imprimir (Deverá exibir o endereço e o valor contido em cada posição da matriz)
4. Imprimir linhas x (Deverá solicitar um número inteiro que corresponderá a uma linha da matriz,
todos os valores da linha informada deverão ser impressos, atenção é necessário validar se a linha
existe).
5. Somar linha x (Deverá solicitar do usuário um número inteiro que corresponderá a uma linha da
matriz, todos os valores da linha deverão ser somados e o resultado deverá ser apresentado, atenção
é necessário validar se a linha existe na matriz)
6. Imprimir coluna y (Deverá solicitar um número inteiro que corresponderá a uma coluna da matriz,
todos os valores desta coluna deverão ser impressos, atenção pois é necessário verificar se a coluna
existe na matriz.
7 Somar linha x com coluna y (Deverá solicitar do usuário dois valores (x, y) o primeiro corresponderá
a uma linha da matriz e o segundo a uma coluna, todos os valores da linha e coluna informada deverão
serem somados e o resultado apresentado, atenção pois é necessário verificar se a linha/coluna
existem na matriz). */

programa {
  inclua biblioteca Util --> al
  
  funcao inicio() {
      inteiro matriz[5][6], menu, soma_lx = 0, i = 0, j = 0, linha_buscar, coluna_buscar, soma = 0


    enquanto(menu != 0){
      escreva("..::LINHAS X COLUNAS::..\n")
      escreva("1. Carregar usuário\n")
      escreva("2. Carregar aleatório\n")
      escreva("3. Imprimir\n")
      escreva("4. Imprimir linhas X\n")
      escreva("5. Somar linhas X\n")
      escreva("6. Imprimir coluna Y\n")
      escreva("7. Soma linha X com coluna Y\n")
      escreva("0. SAIR\n")
      leia(menu)

      se(menu == 1){
        escreva("\n")
        para(i = 0; i < 5; i++){
          para(j = 0; j < 6; j++){
            escreva("Digite um valor para posição ", i, "x", j, ":\n")
            leia(matriz[i][j])
          }
        }
        escreva("\n")
      }
      se(menu == 2){
         para(i = 0; i < 5; i++){
          para(j = 0; j < 6; j++){
            matriz[i][j] = al.sorteia(0, 50)
          }
        }
        escreva("\n")
      }
      se(menu == 3){
        escreva("\n")
        para(i = 0; i < 5; i++){
          para(j = 0; j < 6; j++){
            escreva("Valor da posição ", i, "x", j, " = ", matriz[i][j], "\n")
          }
        }
        escreva("\n")
      }
      se(menu == 4){
        escreva("\nInforme a posição de uma linha: ")
        leia(linha_buscar)
        escreva("Valores da linha ", linha_buscar, ": \n")
        se(linha_buscar >= 5){
              escreva("\nPosição informada não existe na matriz!\n")
        }
        senao{
          para(i = 0; i < 5; i++){
            para(j = 0; j < 6; j++){
              se(linha_buscar == i){
                escreva(matriz[i][j], "\n")
              }
            }
          }
        }
        escreva("\n")
      }
      se(menu == 5){
        soma_lx = 0
        escreva("\nInforme uma linha: ")
        leia(linha_buscar)
        se(linha_buscar >= 5){
          escreva("\nPosição informada não existe na matriz!\n")
          escreva("\n")
        }
        senao{
          para(i = 0; i < 5; i++){
            para(j = 0; j < 6; j++){
              se(linha_buscar == i){
                soma_lx = soma_lx + matriz[i][j]
              }
            }
          }
          escreva("\nSomas das linhas: ", soma_lx, "\n")
        }
              
      }
      se(menu == 6){
        escreva("\nInforme a posição de uma coluna: ")
        leia(coluna_buscar)
        se(coluna_buscar == j){
          para(i = 0; i < 5; i++){
            para(j = 0; j < 6; j++){
              escreva(matriz[i][j], "\n")
            }
          }
        }
        escreva("\n")
      }
      se(menu == 7){
        soma = 0
        escreva("\nInforme a posição de uma linha: ")
        leia(linha_buscar)
        escreva("Informe a posição de uma coluna: ")
        leia(coluna_buscar)
        se(linha_buscar >= 5 ou coluna_buscar >= 6){
              escreva("\nUma das posições informadas não existe na matriz!\n")
            }
        senao{
          para(i = 0; i < 5; i++){
            para(j = 0; j < 6; j++){
              se(linha_buscar == i e coluna_buscar == j){
                soma = soma + matriz[i][j]
              }
            }
          }
        escreva("\nSoma da linha ", i, " com a coluna ", j, ": ", soma, "\n")
        escreva("\n")
        }
        
      }
    }
  }
}
