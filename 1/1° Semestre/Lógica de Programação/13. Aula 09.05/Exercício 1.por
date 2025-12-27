/*Crie uma matriz capaz de armazenar 9 valores inteiros quaisquer, baseado nessa matriz
implemente o menu abaixo para manipular as informações desta matriz.
MENU
1. Carregar (Usuário deverá fornecer os dados para preencher cada uma das posições da matriz)
2. Imprimir (Deverá exibir o valor contido em cada uma das posições da matriz)
3. Somar (Deverá somar todos os valores armazenados em cada uma das posições e exibir o resultado)
4. Zerar (Deverá zerar os valores armazenados em cada uma das posições da matriz).
9. Sair */

programa {
  funcao inicio() {
    inteiro matriz[3][3], menu, soma, i = 0, j = 0

    enquanto(menu != 9){
      escreva("..::BÁSICO::..\n")
      escreva("1. Carregar\n")
      escreva("2. Imprimir\n")
      escreva("3. Somar\n")
      escreva("4. Zerar\n")
      escreva("9. SAIR\n")
      leia(menu)

      se(menu == 1){       
        escreva("\n")
        para(i = 0; i < 3; i++){
          para(j = 0; j < 3; j++){
            escreva("Digite um valor para posição ", i, "x", j, ":\n")
            leia(matriz[i][j])
          }
        }
        escreva("\n")
      }
      se(menu == 2){
        escreva("\n")
        para(i = 0; i < 3; i++){
          para(j = 0; j < 3; j++){
            escreva("Valor da posição ", i, "x", j, " = ", matriz[i][j], "\n")
          }
        }
        escreva("\n")
      }
      se(menu == 2){
        para(i = 0; i < 3; i++){
          para(j = 0; j < 3; j++){
            soma = soma + matriz[i][j]
          }
        }
        escreva("Soma dos valores da matriz: ", soma, "\n")
        escreva("\n")
      }
      se(menu == 2){
        para(i = 0; i < 3; i++){
          para(j = 0; j < 3; j++){
            matriz[i][j] = 0
          }
        }
        escreva("\n")
      }
    }
  }
}
