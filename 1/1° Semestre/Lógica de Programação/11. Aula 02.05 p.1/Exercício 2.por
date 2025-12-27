/*Crie uma aplicação console responsável por armazenar 10 valores de mensalidades,
a aplicação deverá conter um menu interativo com as opções abaixo relacionadas:
..:: MENSALIDADES ::..
1. Zerar (deverá percorrer o vetor e atribuir valor zero a todos os endereços)
2. Carregar (deverá solicitar do usuário 10 mensalidades, cada mensalidade informada deverá ser
armazenada em uma posição do vetor).
3. Imprimir (deverá percorrer o vetor e exibir todas as mensalidades, exiba também a posição em
que a mensalidade está armazenada no vetor)
4. Somar (Deverá percorrer o vetor, somar todas as mensalidades e exibir o resultado). */

programa {
  funcao inicio() {
    real v[10], i = 0, menu, soma = 0

   enquanto(menu != 0){
      escreva("\n..::MENSALIDADES::..\n")
      escreva("1. Zerar\n")
      escreva("2. Carregar\n")
      escreva("3. Imprimir\n")
      escreva("4. Somar\n")
      escreva("0. SAIR\n")
      leia(menu)
 
      se(menu == 1){
        para(i = 0; i < 10; i++){
          v[i] = 0
        }
      }
      se(menu == 2){
        escreva("\nInforme 10 mensalidades: \n")
        para(i = 0; i < 10; i++){ 
          leia(v[i])
        }
      }
      se(menu == 3){
        para(i = 0; i < 10; i++){
          escreva(v[i], "\n")
        }
      }
      se(menu == 4){
        para(i = 0; i < 10; i++){
          soma = soma + v[i]
        }
      escreva("\nSoma das mensalidades: ", soma, "\n")
      }
   }
  }
}
