/*Crie uma aplicação que contenha um menu interativo com as
seguintes opções 1. Contar pares; 2. Contar ímpares; 3. Produto pares; 4. Produto ímpares; 9. Sair. Para
cada uma das opções deverá ser solicitado um número inteiro quando o usuário acessar a opção,
baseado no número informado, percorra de 1 até o número informado e execute cada uma das
operações de acordo com a descrição da opção do menu e no final apresente o resultado da operação.*/

programa {
  funcao inicio() {
    inteiro menu_opcao, valor, i = 1, cont_A = 0, cont_B = 0, cont_C = 1, cont_D = 1

    enquanto(menu_opcao != 9){
      escreva("..::MENU INTERATIVO 6 OPÇÕES::..\n")
      escreva("\n1. Contar pares\n")
      escreva("2. Contar ímpares\n")
      escreva("3. Produto pares\n")
      escreva("4. Produto ímpares\n")
      escreva("9. SAIR\n")
      leia(menu_opcao)
    
     se(menu_opcao == 1){
      escreva("\n..::CONTAR PARES::..")
      escreva("\nInforme um valor: \n")
      leia(valor) 
      para(i = 1; i <= valor; i++){
        se((i % 2) == 0){
          cont_A = cont_A + 1
        }
      }
      escreva("\nResultado contar pares: ", cont_A, "\n")
      escreva("\n")
    }
      se(menu_opcao == 2){
        escreva("\n..::CONTAR ÍMPARES::..")
        escreva("\nInforme um  valor: \n")
        leia(valor)
        para(i = 1; i <= valor; i++){
          se((i % 2) != 0){
            cont_B = cont_B + 1
          }
        }
        escreva("\nResultado contar ímpares: ", cont_B, "\n")
        escreva("\n")
      }
      se(menu_opcao == 3){
        escreva("\n..::PRODUTO PARES::..")
        escreva("\nInforme um valor: \n")
        leia(valor)
        para(i = 1; i <= valor; i++){
          se((i % 2) == 0){
            cont_C = cont_C * i
          }
        }
        escreva("\nResultado produto pares: ", cont_C, "\n")
        escreva("\n")
      }
      se(menu_opcao == 4){
        escreva("\n..::PRODUTO ÍMPARES::..")
        escreva("\nInforme um valor: \n")
        leia(valor)
        para(i = 1; i <= valor; i++){
          se((i % 2) != 0){
            cont_D = cont_D * i
          }
        }
        escreva("\nResultado produto ímpares: ", cont_D, "\n")
        escreva("\n")
      }
    }
  }
}
