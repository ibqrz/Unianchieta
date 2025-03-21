/*Escreva uma aplicação de console, que ao ser executada, seja capaz armazenar ATÉ (e não mais
que) 10 números de Registros Acadêmicos (RA's). Toda a manipulação dos RA's deverá ser realizada
através de um MENU.
MENU
1 – Adicionar (deverá solicitar do usuário 10 RAs e preencher o vetor)
2 - Remover (deverá solicitar o RA que deseja ser removido, percorrer o vetor, e se encontrar o RA
fornecido em alguma das posições do vetor, deverá limpar o valor armazenado naquela posição)
3 - Imprimir posição (deverá solicitar o RA e imprimir a posição que ele está armazenado, as posições
vazias também devem ser impressas, no entanto, com alguma informação que indique que não há nela
um RA cadastrado)
4 - Imprimir todos
5 - Contar (deverá contar o número de RA's cadastrados, lembre-se que algumas posições podem ter o
RA removido, estas posições vazias não devem ser consideradas na contagem).
9 - Sair. */

programa {
  funcao inicio() {
    inteiro menu, ra[10], i = 0, ra_buscar, cont = 0, posicao = 1

    enquanto(menu != 9){
      escreva("..::RA::..\n")
      escreva("1. Adicionar\n")
      escreva("2. Remover\n")
      escreva("3. Imprimir posição\n")
      escreva("4. Imprimir todos\n")
      escreva("5. Contar\n")
      escreva("9. SAIR\n")
      leia(menu)

      se(menu == 1){
        escreva("\n")
        para(i = 0; i < 10; i++){
          escreva("RA: ")
          leia(ra[i])
        }
        escreva("\n")
      }
      se(menu == 2){
        escreva("\nInforme o RA que deseja remover: ")
        leia(ra_buscar)
        para(i = 0; i < 10; i++){
          se(ra_buscar == ra[i])
          ra[i] = 0
        }
        escreva("\n")
      }
      se(menu == 3){
        escreva("\n")
        enquanto(posicao <= 10){
          para(i = 0; i < 10; i++){
            escreva(posicao, "° RA: ", ra[i], "\n")
              posicao++
          }
        }
        escreva("\n")
      }
      se(menu == 4){
        escreva("\n")
        para(i = 0; i < 10; i++){
          se(ra[i] > 0){
            escreva("RA: ", ra[i], "\n")
          }
        }
        escreva("\n")
      }
      se(menu == 5){
        para(i = 0; i < 10; i++){
          se(ra[i] > 0){
            cont = cont + 1
          }
        }
        escreva("\nQuantidade de RA's: ", cont, "\n")
      }
    }
  }
}
