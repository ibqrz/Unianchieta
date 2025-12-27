/*Crie uma aplicação console, esta aplicação deverá ser capaz de armazenar até 100
diferentes salários de funcionários. Logo abaixo é apresentado um menu de console que deverá realizar
N operações sobre os diferentes salários armazenados.
MENU - SALÁRIOS
01 - Adicionar
02 - Remover posição Y (remove um salário de uma posição informada pelo usuário, é importante
validar se a posição informada existe no vetor).
03 - Imprimir todos
04 - Pesquisar salário X (deverá solicitar do usuário o salário desejado e pesquisar se existe no vetor,
caso exista (na primeira ocorrência dele), deverá exibir a posição que ele está armazenado e parar a
execução do processamento)
05 - Adicionar na posição (deverá solicitar do usuário o valor do salário e posição que deseja armazená-
lo no vetor caso ela não esteja ocupada, é importante validar se aposição informada pelo usuário existe
no vetor)
06 - Pesquisar a quantidade salários X (deverá solicitar do usuário um salário e contar quantas vezes
este salário existe no vetor)
07 - Somar salários
08 - Somar salários X (deverá percorrer o vetor e somar os valores com as ocorrências de igual valor)
09 - Contar salários
10 - Contar salários X (deverá percorrer o vetor e contar quantas vezes o salário X aparece no mesmo)
11 - Contar salários maiores que X
12 - Maior salário
13 - Menor salário
14 - Média salários
15 - Remover salários valor X
16 - Remover todos os salários
17 - Imprimir salário posição Y
18 - Imprimir salários menores que X
19 - Aplicar acréscimo de Z% em todos os salários
20 - Aplicar desconto de Z% em salários maiores que X
99 - Sair.
Digite a opção desejada: */

programa {
  funcao inicio() {
    real menu, salario[100],  media, acrescimo, desconto, posicao_buscar, salario_buscar 
    real posicao, salario, ap_acres, ap_desc, salario_menor
    real salario_x = 0, soma_x = 0, soma = 0, i = 0, maior = 0, menor = 0, cont_X = 0, cont = 0, cont_maiorX = 0, acres, desc
    
    enquanto(menu != 99){
      escreva("..::SALÁRIOS::..\n")
      escreva("1. Adicionar\n")
      escreva("2. Remover posição Y\n")
      escreva("3. Imprimir todos\n")
      escreva("4. Pesquisar salário X\n")
      escreva("5. Adicionar na posição\n")
      escreva("6. Pesquisar a quantidade salários X\n")
      escreva("7. Somar salários\n")
      escreva("8. Somar salários X\n")
      escreva("9. Contar salários\n")
      escreva("10. Contar salários X\n")
      escreva("11. Contar salários maiores que X\n")
      escreva("12. Maior salário\n")
      escreva("13. Menor salário\n")
      escreva("14. Média salários\n")
      escreva("15. Remover salários valor X\n")
      escreva("16. Remover todos os salários\n")
      escreva("17. Imprimir salário posição Y \n")
      escreva("18. Imprimir salários menores que X\n")
      escreva("19. Aplicar acréscimo de Z% em todos os salários\n")
      escreva("20. Aplicar desconto de Z% em salários maiores que X\n")
      escreva("99. SAIR\n")
      leia(menu)

      se(menu == 1){
        escreva("\nInforme um salário: ")
          leia(salario[i])
          i++
          escreva("\n")
      }
      se(menu == 2){
           escreva("\nInforme uma posição: ")
        leia(posicao_buscar)
        para(i = 0; i < 100; i++){
          se(posicao_buscar == i){
            salario[i] = 0
          }
        }
        escreva("\n")
      }
      se(menu == 3){
        escreva("\n")
        para(i = 0; i < 100; i++){
          escreva(salario[i], "\n")
        }
        escreva("\n")
      }
      se(menu == 4){
        escreva("\nInforme o salário que deseja buscar: ")
        leia(salario_buscar)
        para(i= 0; i < 100; i++){
          se(salario_buscar == salario[i]){
          escreva("O salário que busca já foi informado na posição: ", i, "\t")
          }
        }
        escreva("\n")
      }
      se(menu == 5){
        escreva("\nInforme uma posição: ")
        leia(posicao) 
        se(posicao == i){
          escreva("\nA posição desejada ja se encontra ocupada.\n")
          escreva("\n")
        }
        senao{
          posicao = i
          escreva("Informe um salário: ")
          leia(salario[i])
          escreva("\n")
        }
      }
      se(menu == 6){
        escreva("\nInforme um salário: ")
        leia(salario_buscar)
        para(i = 0; i < 100; i++){
          se(salario_buscar == salario[i]){
            cont = cont + 1
          }
        }
        escreva("Quantidade dos salários que foram pesquisados: ", cont,"\n")
        escreva("\n")
      }
      se(menu == 7){
        para(i = 0; i < 100; i++){
          se(idade[i] > 0){
            soma = soma + salario[i]
          }
        }
        escreva("\nA soma de todas os salários é: ", soma, "\n")
        escreva("\n")
      }
      se(menu == 8){
        escreva("\nInforme um salário: ")
        leia(salario_buscar)
        para(i = 0; i < 100; i++){
          se(salario_buscar == salario[i]){
            se(salario[i] > 0){
              soma_x = soma_x + salario[i]
            }
          }
        }
        escreva("\nA soma dos salários pesquisados é: ", soma_x, "\n")
        escreva("\n")
      }
      se(menu == 9){
        para(i = 0; i < 100; i++){
            se(salario[i] > 0){
              cont = cont + 1
            }
        }
        escreva("\nQuantidade salários: ", cont, "\n")
        escreva("\n")
      }
      se(menu == 10){
        escreva("\nInforme um salário: ")
        leia(salario_buscar)
        para(i = 0; i < 100; i++){
          se(salario_buscar == salario[i]){
            se(salario[i] > 0){
              cont_X = cont_X + 1
            }
          }
        }
        escreva("\nA soma dos salários pesquisados é: ", cont_X, "\n")
        escreva("\n")
      }
      se(menu == 11){
        escreva("\nInforme um salário: ")
        leia(salario_buscar)
        para(i = 0; i < 100; i++){
          se(salario[i] > salario_buscar){
              cont_maiorX = cont_maiorX + 1
          }
        }
        escreva("\nA soma dos salários pesquisados é: ", cont_maiorX, "\n")
        escreva("\n")
      }
      
      para(i = 0; i < 100; i++){
        salario[i] = maior
        menor = maior
        se(salario[i] > maior){
          maior = salario[i]
        }
        senao se(salario[i] < menor){
          menor = salario[i]
        }
      }
      
      se(menu == 12){
        escreva("\nMaior salário: ", maior, "\n")
        escreva("\n")
      }
      se(menu == 13){
        escreva("\nMenor salário: ", menor, "\n")
        escreva("\n")
      }
      se(menu == 14){
        para(i = 0; i < 100; i++){
          media = salario[i] / 2
        }
        escreva("\nMédia dos salários: ", media, "\n")
        escreva("\n")
      }
      se(menu == 15){
        escreva("\nInforme um salário para ser removido: ")
        leia(salario)
        para(i = 0; i < 100; i++){
          se(salario == salario[i]){
            salario[i] = 0
          }
        }
        escreva("\n")
      }
      se(menu == 16){
        para(i = 0; i < 100; i++){
        salario[i] = 0
        }
        escreva("\n")
      }
      se(menu == 17){
        escreva("\nInforme uma posição: ")
        leia(posicao_buscar)
        para(i = 0; i < 100; i++){
          se(posicao_buscar == i){
            escreva("Salário na posição informada: ", salario[i], "\n")
          }
        }
        escreva("\n")
      }
      se(menu == 18){
        escreva("\nInforme um salário: ")
        leia(salario_buscar)
        para(i = 0; i < 100; i++){
          se(salario[i] < salario_buscar){
            escreva("\nSalário menores que ", salario_buscar, " : ", salario[i])
          }
        }
        escreva("\n")
      }
      se(menu == 19){
        escreva("\nInforme o valor do acréscimo: ")
        leia(acrescimo)
        para(i = 0; i < 100; i++){
          acres = salario[i] * acrescimo
          ap_acres = salario[i] + acres
          escreva("\nSalários com acréscimo: ", ap_acres)
        }
        escreva("\n")
      }
      se(menu == 20){
        escreva("\nInforme o valor do acréscimo: ")
        leia(desconto)
        escreva("Informe um salário: ")
        leia(salario_menor)
        para(i = 0; i < 100; i++){
          se(salario[i] < salario_menor){
            desc = salario_menor * desconto
            ap_desc = salario[i] - desc
            escreva("\nSalários menores que ", salario_menor, salario[i]," com desconto: ", ap_desc, "\n")
          }
        }
        escreva("\n")
      }
    }
  }
}
