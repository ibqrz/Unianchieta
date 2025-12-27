/*Crie uma matriz capaz de armazenar 1000 valores inteiros, baseado nesta matriz
implemente o menu abaixo (Dica – Crie uma matriz menor para conferir se os métodos irão funcionar
e somente depois aumente o tamanho):
MENU – PROCESSAMENTO
1. Carregar aleatório (considere valores entre 0 e 5000)
2. Imprimir todos
3. Maior valor (percorra a matriz e localize o maior valor existente, imprima a posição e valor)
4. Menor valor (idem item 3)
5. Posição e Núm. de Repetições (solicite do usuário um valor inteiro, percorra a matriz e imprima as
posições onde o valor está contido, no final do processamento imprima a quantidade de vezes que o
valor existe)
6. Pares (percorra a matriz e imprima na tela apenas os números pares)
7. Relatório Pares x Ímpares (percorra a matriz, ao término do processamento exiba as seguintes
informações:
Número de valores pares e ímpares existentes;
Soma dos valores pares e ímpares;
Maior e menor número par;
Maior e menor número ímpar;
Valor médio dos valores pares e ímpares;
Maior soma (compare as somas e exiba o que contiver a maior soma);
Maior contagem (compare a contagem e exiba o que contiver a maior contagem))
9. Sair */

programa {
  inclua biblioteca Util --> al 
  
  funcao inicio() {
      inteiro matriz[10][100], menu, i = 0, j = 0, maior = 0, menor = 0, maior_p = 0, menor_p = 9999, media_p = 0, menor_imp = 9999, maior_imp = 0, media_imp = 0, soma_imp = 0, soma_p = 0, cont_imp = 0, cont_p = 0, valor_buscar, cont = 0, maior_soma = 0, maior_cont = 0

    enquanto(menu != 9){
      escreva("..::PROCESSAMENTO::..\n")
      escreva("1. Carregar aleatório\n")
      escreva("2. Imprimir todos\n")
      escreva("3. Maior valor\n")
      escreva("4. Menor valor\n")
      escreva("5. Posição e número de repetições\n")
      escreva("6. Pares\n")
      escreva("7. Relátorio Pares X Ímpares\n")
      escreva("9. SAIR\n")
      leia(menu)

      se(menu == 1){
        para(i = 0; i < 10; i++){
          para(j = 0; j < 100; j++){
            matriz[i][j] = al.sorteia(0, 5000)
          }
        }
        escreva("\n")
      }
      se(menu == 2){
        escreva("\n")
        para(i = 0; i < 10; i++){
          para(j = 0; j < 100; j++){
            escreva(i, " X ", j, " = ", matriz[i][j], "\n")
          }
        }
        escreva("\n")
      }
      se(menu == 3){
        maior = 0
        para(i = 0; i < 10; i++){
          para(j = 0; j < 100; j++){
            maior = matriz[i][j]
            se(matriz[i][j] > maior){
              maior = matriz[i][j]
            }
          }
        }
        escreva("\nMaior valor da matriz: ", maior, "\n")
        escreva("\n")
      }
      se(menu == 4){
        menor = 0
        para(i = 0; i < 10; i++){
          para(j = 0; j < 100; j++){
            menor = matriz[i][j]
            se(matriz[i][j] < menor){
              menor = matriz[i][j]
            }
          }
        }
        escreva("\nMenor valor da matriz: ", menor, "\n")
        escreva("\n")
      }
      se(menu == 5){
        cont = 0
        escreva("\nInforme um valor: ")
        leia(valor_buscar)
        escreva("Posição que o valor se encontra: \n")
        para(i = 0; i < 10; i++){
          para(j = 0; j < 100; j++){
            se(valor_buscar == matriz[i][j]){
              escreva(i, "X", j, " = ", valor_buscar,"\n")
              cont++
            }
          }
        }
        escreva("Quantidade de vezes que o número se repete: ", cont, "\n")
        escreva("\n")
      }
      se(menu == 6){
        escreva("\nPar: \n")
        para(i = 0; i < 10; i++){
          para(j = 0; j < 100; j++){
            se((matriz[i][j] % 2) == 0){
              escreva(matriz[i][j], "\n")
            }
          }
        }
        escreva("\n")
      }
      se(menu == 7){
        cont = 0
        maior_p = 0
        menor_p = 9999
        media_p = 0
        soma_imp = 0
        soma_p = 0
        menor_imp = 9999
        maior_imp = 0 
        escreva("\n")
        para(i = 0; i < 10; i++){
          para(j = 0; j < 100; j++){
            se((matriz[i][j] % 2) == 0){
              escreva("Par: ", matriz[i][j], "\n")
              soma_p = soma_p + matriz[i][j]
              se(matriz[i][j] > maior_p){
                maior_p = matriz[i][j]
              }
              se(matriz[i][j] < menor_p){
                menor_p = matriz[i][j]
              }
              cont_p++

            }
            senao{
              escreva("Ímpar: ", matriz[i][j], "\n")
              soma_imp = soma_imp + matriz[i][j]
              se(matriz[i][j] > maior_imp){
                maior_imp = matriz[i][j]
              }
              se(matriz[i][j] < menor_imp){
                menor_imp = matriz[i][j]
              }
              cont_imp++
            }
          }
        }
        
        media_p = soma_p / cont_p
        media_imp = soma_imp / cont_imp

        escreva("\nSoma dos números pares: ", soma_p, "\n")
        escreva("Soma dos números ímpares: ", soma_imp, "\n")
        
        escreva("\nMaior valor par: ", maior_p, "\n")
        escreva("Menor valor par: ", menor_p, "\n")
        escreva("\n")

        escreva("Maior valor ímpar: ", maior_imp, "\n")
        escreva("Menor valor ímpar: ", menor_imp, "\n")
        escreva("\n")

        escreva("Valor médio dos valores pares: ", media_p,"\n")
        escreva("Valor médio dos valores ímpares: ", media_imp, "\n")
        escreva("\n")
                      
        se(soma_p > soma_imp){
          escreva("A soma dos valores pares é maior\n")
        }
        senao{
          escreva("A soma dos valores ímpares é maior\n")
        }
        escreva("\n")  
        se(cont_p > cont_imp){
          escreva("A quantidade de números pares é maior\n")
        }
        senao se(cont_imp > cont_p){
          escreva("A quantidade de números ímpares é maior\n")
        }
        senao se(cont_imp == cont_p){
          escreva("A quantidade de números ímpares e pares é igual\n")
        }
        escreva("\n")            
      }
    }
  }
}
