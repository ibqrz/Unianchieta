/*Crie uma aplicação console responsável por armazenar 8 idades de alunos, a aplicação deverá
conter um menu interativo com as opções abaixo relacionadas:
..:: IDADES ::..
1. Zerar (deverá percorrer o vetor e atribuir valor zero a todos os endereços)
2. Carregar (deverá solicitar do usuário 8 idades que serão armazenadas)
3. Imprimir (deverá percorrer o vetor e exibir todas as idades do vetor)
4. Somar (Deverá percorrer o vetor, somar todas as idades e exibir o resultado)
5. Pares (Deverá percorrer o vetor e exibir todas as idades pares)
6. Contar pares (Deverá percorrer o vetor, contar todas as idades pares e exibir a contagem)
7. Somar pares (Deverá percorrer o vetor, somar todas as idades que são pares e exibir a soma)
8. Menores idade (Deverá percorrer o vetor e exibir todas as idades que menores que 18)
9. Contar maiores idade (Deverá percorrer o vetor e contar o número de idades maiores ou igual
a 18 anos e exibir o resultado da contagem).
10. Somar maiores idade (Deverá percorrer o vetor e somar as idades maiores ou igual a 18 anos e
exibir o resultado da soma). */

programa {
  funcao inicio() {
    real v[8], i = 0, menu, soma = 0, cont = 0, soma_par = 0, cont_maiores = 0, soma_maiores = 0

   enquanto(menu != 0){
      escreva("\n..::IDADES::..\n")
      escreva("1. Zerar\n")
      escreva("2. Carregar\n")
      escreva("3. Imprimir\n")
      escreva("4. Somar\n")
      escreva("5. Pares\n")
      escreva("6. Contar pares\n")
      escreva("7. Somar pares\n")
      escreva("8. Menores de idade\n")
      escreva("9. Contar maiores de idade\n")
      escreva("10 Somar maiores de idade\n")
      escreva("0. SAIR\n")
      leia(menu)
 
      se(menu == 1){
        para(i = 0; i < 8; i++){
          v[i] = 0
        }
      }
      se(menu == 2){
        escreva("\nInforme 10 idades: \n")
        para(i = 0; i < 8; i++){ 
          leia(v[i])
        }
      }
      se(menu == 3){
        para(i = 0; i < 8; i++){
          escreva(v[i], "\n")
        }
      }
      se(menu == 4){
        para(i = 0; i < 8; i++){
          soma = soma + v[i]
        }
      escreva("\nSoma das idades: ", soma, "\n")
      }
      se(menu == 5){
        escreva("\nIdades pares: \n")
        para(i = 0; i < 8; i++){
          se((v[i] % 2) == 0){
            escreva(v[i], "\n")
          }
        }
      }
      se(menu == 6){
        escreva("\nQuantidade de idades pares: \n")
        para(i = 0; i < 8; i++){
          se((v[i] % 2) == 0){
            cont = cont + 1
          }
        }
        escreva(cont, "\n")
      }
      se(menu == 7){
        para(i = 0; i < 8; i++){
          se((v[i] % 2) == 0){
            soma_par = soma_par + v[i]
          }
        }
        escreva("\nSoma das idades pares: \n", soma_par, "\n")
      }
      se(menu == 8){
        escreva("\nMenores de idade: \n")
        para(i = 0; i < 8; i++){
          se(v[i] < 18){
            escreva(v[i], "\n")
          }
        }
      }
      se(menu == 9){
        escreva("\nQuantidade de maiores de idade: \n")
        para(i = 0; i < 8; i++){
          se(v[i] > 18){
            cont_maiores = cont_maiores + 1
          }
        }
      }
      se(menu == 10){
        escreva("\nSoma dos maiores de idade: \n")
        para(i = 0; i < 8; i++){
          se(v[i] > 18){
            soma_maiores = soma_maiores + v[i]
            escreva(soma_maiores, "\n")
          }
        }
      }
   }
  }
}
