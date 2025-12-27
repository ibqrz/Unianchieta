/*Crie uma aplicação console responsável por armazenar 60 valores inteiros, a
aplicação deverá conter um menu de console com as opções abaixo relacionada:
..:: SORTEIO ::..
1. Zerar (deverá percorrer o vetor e atribuir valor -1 a todos os endereços)
2. Carregar aleatório (deverá carregar o vetor com valores inteiros aleatórios entre 1 e 60, o aluno
deverá pesquisar gerar valores aleatórios)
3. Imprimir (deverá percorrer o vetor e exibir todos os valores armazenados, exibir também a
posição em que o valor está armazenado)
4. Somar (Deverá percorrer o vetor, somar todos os valores e exibir o resultado)
5. Relatório valores ímpares (Deverá percorrer o vetor e realizar as operações: contar os ímpares,
somar os ímpares e exibir o resultado das operações)
6. Maiores que (Deverá solicitar um valor entre 1 e 60 para o usuário informar, com o valor
informado deve-se percorrer o vetor e exibir todos os valores que contidos maiores que o valor
informado pelo usuário)
7. Quantos existem/repetidos (Deverá solicitar do usuário um valor inteiro entre 1 e 60, o
programa deverá então percorrer o vetor e contar quantas vezes o número informado pelo
usuário existe no vetor e exibir o número de ocorrências encontradas) */

programa {
  inclua biblioteca Util --> al 
  
  funcao inicio() {
    inteiro v[60], menu, i = 0, soma = 0, cont = 0, soma_imp = 0, maior = 0, menor = 0, cont_rep = 0, valor, repetido

    enquanto(menu != 0){
      escreva("..::SORTEIO::..\n")
      escreva("1. Zerar\n")
      escreva("2. Carregar aleatório\n")
      escreva("3. Imprimir\n")
      escreva("4. Somar\n")
      escreva("5. Relatório valores ímpares\n")
      escreva("6. Maiores que...\n")
      escreva("7. Quantos existem/repetidos\n")
      escreva("0 . SAIR\n")
      leia(menu)
    
      se(menu == 1){
        para(i = 0; i < 60; i++){
          v[i] = -1
        }
      }
      se(menu == 2){
        escreva("\n")
        para(i = 0; i < 60; i++){ 
          v[i] = al.sorteia(1, 60)
        }
      }
      escreva("\n")
      se(menu == 3){
        para(i = 0; i < 60; i++){
          escreva(v[i], "\n")
        }
      }
      escreva("\n")
      se(menu == 4){
        para(i = 0; i < 60; i++){
          soma = soma + v[i]
        }
      escreva("\nSoma dos valores: ", soma, "\n")
      escreva("\n")
      }
      se(menu == 5){
        para(i = 0; i < 60; i++){
          se((v[i] % 2) != 0){
            cont = cont + 1
            soma_imp = soma_imp + v[i]
          }
        }
        escreva("\nSoma dos valores ímpares: ", soma_imp, "\n")
        escreva("Contagem dos valores ímpares: ", cont, "\n")
        escreva("\n")
      }
      se(menu == 6){ 
        escreva("\nMaiores que...\n")
        escreva("Digite um valor de 1 a 60: ")
        leia(valor)
        para(i = 0; i < 60; i++){  
          se(v[i] > valor){
            maior = v[i]
          }
          senao{
            menor = v[i]
          }
          escreva("\nNúmeros maiores que o informado: \n", maior, "\n")
        }
        escreva("\n")
      }
      se(menu == 7){
        escreva("Informe um valor: \n")
        leia(repetido)
        para(i = 0; i < 60; i++){
          se(repetido == v[i]){
            cont_rep = cont_rep + 1
          }
        }
        escreva("\nQuantidade de valores repetidos: ", cont_rep, "\n")
        escreva("\n")
      }
    }
  }
}
