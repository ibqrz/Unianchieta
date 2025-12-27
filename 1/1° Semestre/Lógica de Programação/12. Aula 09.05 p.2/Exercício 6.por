/*Crie uma aplicação capaz de armazenar 500 valores inteiros aleatórios entre
1 e 1500, tal aplicação deverá conter o menu abaixo.
MANIPULAÇÃO DE INTEIROS
1. Carregar valores aleatórios (deverá carregar o vetor com valores inteiros sorteados aleatoriamente,
pesquise sobre como gerar valores aleatórios na ferramenta de programação que estiver utilizando)
2. Exibir valores carregados (exibir cada valor armazenado e sua respectiva posição)
3. Pesquisar valor e contar (deverá solicitar do usuário um valor qualquer, deverá exibir em quais
posições o valor pesquisado existe e o número de vezes que o valor foi encontrado)
4. Remover valor e contar remoções (deverá solicitar do usuário um valor qualquer, baseado no valor
informado, devera limpar todas as posições que contiver o valor informado e exibir as posições que o
valor foi removido, no final deverá exibir o número de remoções realizadas)
5. Exibir posições vazias (deverá percorrer a estrutura exibindo quais posições estão vazias)
6. Sortear X posições para remoção aleatoriamente (esta opção deverá executar duas ações, a primeira
é sortear um número aleatório entre 1 e 500 para determinar o número de posições que serão
removidas, baseado nesse número, deverá sortear aleatoriamente quais posições deverão ser
removidas, exemplo: supomos que o primeiro número sorteado seja 6, sendo assim, 6 números
deverão ser removidos, dai deverá ser sorteado aleatoriamente 6 valores entre 1 e 500, por exemplo,
os valores 156, 8, 41, 19, 358, 411, os valores destas posições deverão ser removidos)
7. Contar pares e ímpares e determinar qual é maior (esta opção deverá contar quantos pares e
ímpares existem desconsiderando as posições vazias, deverá exibir o número de cada um e então exibir
qual das duas opções contêm mais valores.  */

programa {
  inclua biblioteca Util --> al

  funcao inicio() {
    
    inteiro menu, v[500], i, valor_buscar, cont = 0, maior_pi = 0, menor_pi = 0, cont_imp = 0, cont_par = 0, remover, posicao
    
    enquanto(menu != 0){
      escreva("..::MANIPULAÇÃO DE INTEIROS::..\n")
      escreva("1. Carregar valores aleatórios\n")
      escreva("2. Exibir valores carregados\n")
      escreva("3. Pesquisar valor e contar\n")
      escreva("4. Remover valor e contar remoções\n")
      escreva("5. Exibir posições vazias\n")
      escreva("6. Sortear X posições para remoção aleatóriamente\n")
      escreva("7. Contar pares e ímpares e determinar qual é maior\n")
      escreva("0. SAIR\n")
      leia(menu)

      se(menu == 1){
        para(i = 0; i < 500; i++){
          v[i] = al.sorteia(1, 1500)
        }
        escreva("\n")
      }
      se(menu == 2){
        escreva("\n")
        para(i = 0; i < 500; i++){
          escreva(v[i], "\n")
        }
        escreva("\n")
      }
      se(menu == 3){
        cont = 0
        escreva("\nInforme um valor: ")
        leia(valor_buscar)
        para(i = 0; i < 500; i++){
          se(valor_buscar == v[i]){
            cont++
          }
        }
        escreva("Quantidade de valores igual a ", valor_buscar, " é: ", cont, "\n")
        escreva("\n")
      }
      se(menu == 4){
        escreva("\nInforme o valor que deseja remover: ")
        leia(valor_buscar)
        para(i = 0; i < 500; i++){
          se(valor_buscar == v[i]){
            v[i] = 0
          }
        }
        escreva("Valor removido!\n")
        escreva("\n")
      }
      se(menu == 5){
        escreva("\nPosições vazias: \n")
        para(i = 0; i < 500; i++){
          se(v[i] == 0){
            escreva(i, "\n")
          }
        }
        escreva("\n")
      }
      se(menu == 6){
        remover = al.sorteia(1, 500)
        para(i = 0; i < 500; i++){
          posicao = al.sorteia(remover, 500)
          se(i == posicao){
            v[i] = 0
          }
        }
        escreva("\n")
      }
      se(menu == 7){
        para(i = 0; i < 500; i++){
          se((v[i] % 2) == 0){
            cont_par++
          }
          senao{
            cont_imp++
          }
        }
        se(cont_imp > cont_par){
          maior_pi = cont_imp
          menor_pi = cont_par
        }
        senao{
          menor_pi = cont_imp
          maior_pi = cont_par
        }
        escreva("\nQuantidade de valores pares: ", cont_par, "\n")
        escreva("Quantidade de valores ímpares: ", cont_imp, "\n")
        escreva("Maior: ", maior_pi, "\n")
        escreva("Menor: ", menor_pi, "\n")
        escreva("\n")
      }
    }
  }
}
