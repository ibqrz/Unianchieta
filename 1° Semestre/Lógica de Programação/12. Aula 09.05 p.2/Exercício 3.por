/*Crie uma aplicação console, esta aplicação deverá ser capaz de armazenar até 100 Idades. O
menu abaixo deverá ser criado para interagir com as idades, é importante lembrar que cada opção do
menu deverá invocar um método da classe que será responsável pela execução dele.
MENU - IDADES
1 - Adicionar
2 - Adicionar Idade na Posição X (deverá solicitar do usuário uma idade e a posição que se deseja
armazenar a idade, caso a posição esteja ocupada, o usuário deverá ser informado que não será
possível adicionar a idade pois a posição está ocupada)
3 - Imprimir Posição X (caso exista uma idade na posição informada, esta idade deverá ser impressa, é
importante validar se a posição informada pelo usuário existe no vetor)
4 - Imprimir Todas
5 - Remover Idade da Posição X (é importante validar se a posição informada pelo usuário existe no
vetor)
6 - Remover Todas (remove todas as idades cadastravas no vetor)
7 - Contar Idades
8 - Somar Idades
9 - Somar Idades Ímpares
10 - Imprimir Idades Pares
99 - Sair. */

programa {
  funcao inicio() {
    inteiro idade[100], menu, i = 0, soma = 0, cont = 0, soma_imp = 0, posicao_buscar, posicao 

    enquanto(menu != 99){
      escreva("..::IDADES::..\n")
      escreva("1. Adicionar\n")
      escreva("2. Adicionar Idade na Posição X\n")
      escreva("3. Imprimir Posição X\n")
      escreva("4. Imprimir Todas\n")
      escreva("5. Remover Idade na Posição X\n")
      escreva("6. Remover Todas\n")
      escreva("7. Contar Ímpares\n")
      escreva("8. Somar Idades\n")
      escreva("9. Somar Idades Ímpares\n")
      escreva("10. Imprimir Idades Pares\n")
      escreva("99. SAIR\n")
      leia(menu)

      se(menu == 1){
        escreva("\nInforme uma idade: ")
          leia(idade[i])
          i++
          escreva("\n")
      }
      se(menu == 2){
        escreva("\nInforme uma posição: ")
        leia(posicao) 
        se(posicao == i){
          escreva("\nA posição desejada ja se encontra ocupada.\n")
          escreva("\n")
        }
        senao{
          posicao = i
          escreva("Informe uma idade: ")
          leia(idade[i])
          escreva("\n")
        }
      }
      se(menu == 3){
        escreva("\nInforme uma posição: ")
        leia(posicao_buscar)
        para(i = 0; i < 100; i++){
          se(posicao_buscar == i){
            escreva("Idade na posição informada: ", idade[i], "\n")
          }
        }
        escreva("\n")
      }
      se(menu == 4){
        escreva("\n")
        para(i = 0; i < 100; i++){
          escreva(idade[i], "\n")
        }
        escreva("\n")
      }
      se(menu == 5){
        escreva("\nInforme a posição da idade que deseja remover: ")
        leia(posicao_buscar)
        para(i = 0; i < 100; i++){
          se(posicao_buscar == i){
            idade[i] = 0
          }
        }
        escreva("\n")
      }
      se(menu == 6){
        para(i = 0; i < 100; i++){
          idade[i] = 0
        }
        escreva("\n")
      }
      se(menu == 7){
        para(i = 0; i < 100; i++){
          se((idade[i] % 2) != 0){
            se(idade[i] > 0){
              cont = cont + 1
            }
          }
        }
        escreva("\nQuantidade de idades ímpares: ", cont, "\n")
        escreva("\n")
      }
      se(menu == 8){
        para(i = 0; i < 100; i++){
          se(idade[i] > 0){
            soma = soma + idade[i]
          }
        }
        escreva("\nA soma de todas as idade é: ", soma, "\n")
        escreva("\n")
      }
      se(menu == 9){
        para(i = 0; i < 100; i++){
          se((idade[i] % 2) != 0){
            se(idade[i] > 0){
              soma_imp = soma_imp + idade[i]
            }
          }
        }
        escreva("\nA soma das idades ímpares é: ", soma_imp, "\n")
        escreva("\n")
      }
      
      se(menu == 10){
        escreva("\n")
        para(i = 0; i < 100; i++){
          se((idade[i] % 2) == 0){
            escreva(idade[i], "\n")
          }
        }
        escreva("\n")
      }
    }
  }
}
