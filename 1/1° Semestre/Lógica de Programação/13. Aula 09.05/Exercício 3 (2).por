programa {
  inclua biblioteca Util --> aleatorio
  
  funcao inicio() {
    inteiro matriz[2][10], opcao, i = 0, j = 0, soma_linha = 0, soma_coluna = 0, coluna_buscar,  maior_linha = 0, maior_coluna = 0, linha_buscar, soma = 0, linha, coluna

    enquanto(opcao != 9){
      escreva("\n   .::LINHAS X COLUNAS 2::. ")
      escreva("\n 1. Carregar aleatório ")
      escreva("\n 2. Imprimir todos ")
      escreva("\n 3. Soma por linha ")
      escreva("\n 4. Soma por coluna ")
      escreva("\n 5. Linha com a maior soma ")
      escreva("\n 6. Coluna com maior soma ")
      escreva("\n 7. Maior soma linha X coluna Y ")
      escreva("\n 9. SAIR\n")
      leia(opcao)
    
    se(opcao == 1){
      para(i = 0; i < 2; i++){
        para(j = 0; j < 10; j++){
          matriz[i][j] = aleatorio.sorteia(1, 20)
        }
      }

    } se(opcao == 2){
      para(i = 0; i < 2; i++){
        para(j = 0; j < 10; j++){
          escreva(" O valor da posição ", i, " X ", j, " é  ", matriz[i][j], " \n")
        }
      }

    } se(opcao == 3){
      soma_linha = 0
      escreva("\n")

      para(i = 0; i < 2; i++){
        para(j = 0; j < 10; j++){
          soma_linha = soma_linha + matriz[i][j]
        }

        escreva(" A soma da linha ", i, " é ", soma_linha, " \n")

      }

    } se(opcao == 4){
      soma_coluna = 0

      escreva("\n\n Digite uma coluna: ")
      leia(coluna_buscar)

      para(i = 0; i < 2; i++){
        para(j = 0; j < 10; j++){
          se(coluna_buscar == j){
            soma_coluna = soma_coluna + matriz[i][j]
          }
        }
      }

      escreva("\n A soma da coluna ", coluna_buscar, " é ", soma_coluna, " \n\n")

    } se(opcao == 5){
      soma_linha = 0

      para(i = 0; i < 2; i++){
        para(j = 0; j < 10; j++){
          soma_linha = soma_linha + matriz[i][j]
          maior_linha = soma_linha

          se(soma_linha > maior_linha){
            maior_linha = soma_linha
            linha = i       
          }
        }

        escreva("\n A soma da linha ", i, " é ", soma_linha, " \n")

      }

      escreva("\n")

    } se(opcao == 6){
      soma_coluna = 0 

      para(i = 0; i < 2; i++){
        para(j = 0; j < 10; j++){
          soma_coluna = soma_coluna + matriz[i][j]
          maior_coluna = soma_coluna

          se(soma_coluna > maior_coluna){
            maior_coluna = soma_coluna 
            coluna = j      
          }
        }
      }

      escreva("\n A soma da coluna ", j, " é ", soma_coluna, " \n\n")

    } se(opcao == 7){
      soma_coluna = 0
      soma_linha = 0

      escreva("\n Digite a posição de uma linha: ")
      leia(linha_buscar)

      escreva("\n Digite a posição de uma coluna: ")
      leia(coluna_buscar)

      se(linha_buscar >= 2 ou coluna_buscar >= 10){
        escreva("\n Uma das posições informadas não existe na matriz! \n")

      } senao {
        para(i = 0; i < 2; i++){
          para(j = 0; j < 10; j++){
            se(matriz[linha_buscar][coluna_buscar] == matriz[i][j]){
              soma_coluna = soma_coluna + matriz[i][j]
              maior_coluna = soma_coluna

              se(soma_coluna > maior_coluna){
                maior_coluna = soma_coluna      
              } 

              soma_linha = soma_linha + matriz[i][j]
              maior_linha = soma_linha

              se(soma_linha > maior_linha){
                maior_linha = soma_linha       
              }
            } 
          } 
        }

           se(maior_linha > maior_coluna){
            escreva("\n A soma da linha ", linha_buscar, " é maior que a coluna ", coluna_buscar, " (", maior_linha, ") \n")

          } senao{
            escreva("\n A soma da coluna ", coluna_buscar, " é maior que a linha ", linha_buscar, " (", maior_coluna, ") \n")
            }
        }
      }
    }
  }
}
