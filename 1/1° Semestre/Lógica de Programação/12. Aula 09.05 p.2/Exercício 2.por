/*Crie uma aplicação console, esta aplicação deve ser capaz de armazenar 10 valores
numéricos reais (alturas), para manipular este vetor, deve-se criar o menu com as opções abaixo.
MENU
1 - Adicionar (deverá solicitar a POSIÇÃO e VALOR do usuário, o valor fornecido, deverá ser adicionado
na posição informada, caso a posição informada não exista, deverá exibir msg para o usuário
informando que a posição é inválida).
2 - Ler (Deverá solicitar do usuário uma posição qualquer do vetor e então exibir o valor existente nesta
posição, validar se a posição existe antes de ler o valor).
3 - Somar (Deve somar todos os valores do vetor e apresentar o resultado da soma).
4 - Contar (Deve percorrer o vetor e contar quantos valores maior que zero existem no vetor).
5 - Contar posições vazias
9 - Sair. */

programa {
  funcao inicio() {
    inteiro menu, alt[10], posicao[10], i = 0, posicao_buscar = 0, soma = 0, cont = 0, cont_vazio = 0

    enquanto(menu != 9){
      escreva("..::ALTURAS::..\n")
      escreva("1. Adicionar\n")
      escreva("2. Ler\n")
      escreva("3. Somar\n")
      escreva("4. Contar\n")
      escreva("5. Contar posições vazias\n")
      escreva("9. SAIR\n")
      leia(menu)
      
      se(menu == 1){
        escreva("\n")
        para(i = 0; i < 10; i++){
          escreva("Informe a posição e a altura: ")
          leia(posicao[i], alt[i])
        }
        escreva("\n")
      }
      se(menu == 2){
        escreva("\nDigite a posicão que deseja buscar: ")
        leia(posicao_buscar)
        para(i = 0; i < 10; i++){
          se(posicao_buscar == posicao[i]){
            escreva("\n", posicao[i], "° Altura: ", alt[i], "\n")
          }
        }
        escreva("\n")
      }
      se(menu == 3){
        para(i = 0; i < 10; i++){
          soma = soma + alt[i]
        }
        escreva("\nA soma das alturas é: ",soma, "\n")
        escreva("\n")
      }
      se(menu == 4){
        para(i = 0; i < 10; i++){
          se(alt[i] > 0){
            cont = cont + 1
          }
        }
        escreva("\nA quantidade de alturas informadadas é: ", cont, "\n")
        escreva("\n")
      }
      se(menu == 5){
        para(i = 0; i < 10; i++){
          se(alt[i] == 0){
            cont_vazio = cont_vazio + 1
          }
        }
        escreva("\nA quantidade de valores vazios é: ", cont_vazio, "\n")
        escreva("\n")
      }
    }
  }
}
