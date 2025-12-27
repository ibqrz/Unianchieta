/*Crie uma aplicação console responsável por armazenar 60 valores inteiros,
a aplicação deverá conter um menu de console com as opções abaixo relacionada:
..:: SORTEIO 2 ::..
1. Zerar (deverá percorrer o vetor e atribuir valor -1 a todos os endereços)
2. Carregar aleatório (deverá carregar o vetor com valores inteiros aleatórios entre 1 e 60)
3. Imprimir (deverá percorrer o vetor e exibir todos os valores armazenados)
4. Entre valores (deverá solicitar dois valores (ambos entre 1 e 60) do usuário, com base nos
valores fornecidos, deverá percorrer o vetor e exibir todos os valores armazenados que estão
entre os valores fornecidos, por exemplo, se o usuário informar os valores 13 e 20, todos os
valores armazenados entre 13 e 20 presentes no vetor deverão ser exibidos)
5. Exibir repetidos (deverá percorrer o vetor e então verificar quantas vezes cada valor presente
no vetor existe, somente valores que contiver alguma repetição deverão ser exibidos, por
exemplo, se o valores armazenados são 5, 12, 60, 3, 12, 3, 1, a resposta deverá ser 12 = 2, 3 = 2
pois o números 12 e 3 aparecem 2 vezes. Dicas: a) crie dois loopings, o segundo dentro do
primeiro, o primeiro será responsável por percorrer cada posição do vetor e o segundo contará
a quantidade de repetições que existe para cada posição acessada do primeiro; b) Se
considerarmos o exemplo apresentado, serão apresentadas 4 mensagens, 12 = 2, 3 = 2, 12 = 2
e 3 = 2, isso ocorre por que na primeira ocorrência do número 12 haverá uma contagem e ele
aparece 2x então será exibida a primeira mensagem, quando estiver na segunda ocorrência do
número 12 também será computado que o mesmo aparece 2x, então será novamente exibida
a mensagem, não se preocupe com essa situação de aparecer mensagens repetidas). */

programa {
  inclua biblioteca Util --> al 

  funcao inicio() {
  inteiro v[4], menu, i = 0, cont = 0, soma_imp = 0, maior = 0, menor = 0, cont_rep = 0, inv_1, inv_2

    enquanto(menu != 0){
      escreva("..::SORTEIO 2::..\n")
      escreva("1. Zerar\n")
      escreva("2. Carregar aleatório\n")
      escreva("3. Imprimir\n")
      escreva("4. Entre valores\n")
      escreva("5. Exibir valores repetidos\n")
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
          escreva(v[i], "\n")
        }
      }
      se(menu == 3){
        escreva("\n")
        para(i = 0; i < 60; i++){
          escreva(v[i], "\n")
        }
      }
      se(menu == 4){
          escreva("\nInforme dois valores no intervalo de 1 a 60: \n")
          leia(inv_1, inv_2)
          se(inv_1 > inv_2){
            maior = inv_1
            menor = inv_2
          }
          senao{
            maior = inv_2
            menor = inv_1
          }
          escreva("\nPertence ao intervalo de ", menor, " a ", maior, ": \n")
          para(i = 0; i < 60; i++){
            se(v[i] >  menor e v[i] < maior){
              escreva(v[i], "\n")
            }
          }
        }
      escreva("\n")
      se(menu == 5){
        para(i = 0; i < 60; i++){
          se(v[i] == v[i]){
            cont = cont + 1
          escreva(v[i], " = ", cont, "\n")
          }
        }
      }
      escreva("\n")
    }
  }
}