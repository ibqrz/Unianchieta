/*Crie uma aplicação console, esta aplicação deverá conter dois vetores, cada vetor
deverá armazenar 10 números inteiros, os métodos a serem criados para manipulação deverá atender
a necessidade do menu abaixo descrito, é importante lembrar que somente através dos métodos da
classe os vetores devem ser acessados e manipulados.
MENU - VETORES A e B
1 - Adicionar vetor A
2 - Adicionar vetor B
3 - Remover do vetor A valor da posição X
4 - Remover do vetor B valor da posição X
5 - Imprimir vetor A
6 - Imprimir vetor B
7 - Contar valores vetor A
8 - Contar valores vetor B
9 - Somar valores de cada vetor e apresentar
10 - Qual vetor tem maior quantidade de valores?
11 - Qual vetor tem a maior soma de valores?
12 - Transferir valores Pares do vetor A para o B
13 - Transferir valores Ímpares do vetor B para o A
14 - Media de valores de cada vetor
15 - Qual vetor apresenta a maior média?
16 - Maior valor de cada vetor
17 - Menor valor de cada vetor
18 - Qual vetor apresenta o maior valor?
99 - Sair.
Digite a opção desejada: */

programa {
  funcao inicio() {
    inteiro menu, va[10], vb[10], posicao_buscar, media_a, media_b, maior_soma = 0, maior_qnt = 0
    inteiro i = 0, j = 0, cont_a = 0, cont_b = 0, maior_a = 0, menor_a = 0, maior_b = 0, menor_b = 0, soma_a = 0, soma_b = 0

    enquanto(menu != 99){
      escreva("..::VETORES A E B::..\n")
      escreva("1. Adicionar vetor A\n")
      escreva("2. Adicionar vetor B\n")
      escreva("3. Remover do vetor A da posição X\n")
      escreva("4. Remover do vetor B da posição X\n")
      escreva("5. Imprimir vetor A\n")
      escreva("6. Imprimir vetor B\n")
      escreva("7. Contar valores vetor A\n")
      escreva("8. Contar valores vetor B\n")
      escreva("9. Somar valores de cada vetor e apresentar\n")
      escreva("10. Qual vetor tem maior quantidade de valores?\n")
      escreva("11. Qual vetor tem a maior soma de valores?\n")
      escreva("12. Transferir valores Pares do vetor A para o B\n")
      escreva("13. Transferir valores Ímpares do vetor B para o A\n")
      escreva("14. Média de valores de cada vetor\n")
      escreva("15. Qual vetor apresenta maior média?\n")
      escreva("16. Maior valor de cada vetor\n")
      escreva("17. Menor valor de cada vetor\n")
      escreva("18. Qual vetor apresenta o maior valor?\n")
      escreva("99. SAIR\n")
      escreva("Digite a opção desejada: ")
      leia(menu)

      se(menu == 1){
        escreva("\nInforme um valor: ")
          leia(va[i])
          i++
          escreva("\n")
      }
      se(menu == 2){
        escreva("\nInforme um valor: ")
          leia(vb[j])
          j++
          escreva("\n")
      }
      se(menu == 3){
        escreva("\nInforme uma posição: ")
        leia(posicao_buscar)
        para(i = 0; i < 10; i++){
          se(posicao_buscar == i){
             va[i] = 0
          }
        }
        escreva("\n")
      }
      se(menu == 4){
        escreva("\nInforme uma posição: ")
        leia(posicao_buscar)
        para(j = 0; j < 10; j++){
          se(posicao_buscar == i){
             vb[j] = 0
          }
        }
        escreva("\n")
      }
      se(menu == 5){
        escreva("\nValores do vetor A: \n")
        para(i = 0; i < 10; i++){
          escreva(va[i], "\n")
        }
        escreva("\n")
      }
      se(menu == 6){
        escreva("\nValores do vetor B: \n")
        para(j = 0; j < 10; j++){
          escreva(vb[j], "\n")
        }
        escreva("\n")
      }
      se(menu == 7){
        cont_a = 0
        para(i = 0; i < 10; i++){
          se(va[i] > 0){
            cont_a++
          }
        }
        escreva("\nQuantidade de valores no vetor A: ", cont_a, "\n")
        escreva("\n")
      }
      se(menu == 8){
        cont_b = 0
        para(j = 0; j < 10; j++){
          se(vb[j] > 0){
            cont_b++
          }
        }
        escreva("\nQuantidade de valores no vetor B: ", cont_b, "\n")
        escreva("\n")
      }
      se(menu == 9){
        para(i = 0; i < 10; i++){
          se(va[i] > 0){
            soma_a = soma_a + va[i]
          }
        }
        para(j = 0; j < 10; j++){
          se(vb[j] > 0){  
            soma_b = soma_b + vb[j]
          }
        }
        escreva("\nSoma dos valores do vetor A: ", soma_a, "\n")
        escreva("\nSoma dos valores do vetor B: ", soma_b, "\n")
        escreva("\n")
      }
      se(menu == 10){
        cont_a = 0
        para(i = 0; i < 10; i++){
          se(va[i] > 0){
            cont_a++
          }
        }
        cont_b = 0
        para(j = 0; j < 10; j++){
          se(vb[j] > 0){
            cont_b++
          }
        }
        se(cont_a > cont_b){
          escreva("\nA maior quantidade de valores está no vetor A, com ", cont_a, " valores\n")
        }
        senao{
          escreva("\nA maior quantidade de valores está no vetor A, com ", cont_a, " valores\n")
        }
        escreva("\n")
      }
      se(menu == 11){
        para(i = 0; i < 10; i++){
          se(va[i] > 0){
            soma_a = soma_a + va[i]
          }
        }
        para(j = 0; j < 10; j++){
          se(vb[j] > 0){  
            soma_b = soma_b + vb[j]
          }
        }
        se(soma_a > soma_b){
          escreva("\nA soma dos valores do vetor A é maior\n")
        }
        senao{
          escreva("\nA soma dos valores do vetor B é maior\n")
        }
        escreva("\n")
      }
      se(menu == 12){
        para(i = 0; i < 10; i++){
          se(va[i] > 0 e vb[j] > 0){
            se((va[i] % 2) == 0){
              para(j = 0; j < 10; j++){
                vb[j] = va[i]
              }
              va[i] = 0
            }
          }
        }
        escreva("\n")
      }
      se(menu == 13){
        para(j = 0; j < 10; j++){
          se(va[i] > 0 e vb[j] > 0){
            se((vb[j] % 2) != 0){
              para(i = 0; i < 10; i++){
                va[i] = vb[j]
              }
              vb[j] = 0
            }
          }
        }
        escreva("\n")
      }
      se(menu == 14){
        soma_a = 0
        media_a = 0
        para(i = 0; i < 10; i++){
          se(va[i] > 0){
            soma_a = soma_a + va[i]
            media_a = soma_a / i
          }
        }
        soma_b = 0
        media_b = 0
        para(j = 0; j < 10; j++){
          se(vb[j] > 0){
            soma_b = soma_b + vb[j]
            media_b = soma_b / j
          }
        }
      }
      se(menu == 15){
        soma_a = 0
        media_a = 0
        para(i = 0; i < 10; i++){
          se(va[i] > 0){
            soma_a = soma_a + va[i]
            media_a = soma_a / i
          }
        }
        soma_b = 0
        media_b = 0
        para(j = 0; j < 10; j++){
          se(vb[j] > 0){
            soma_b = soma_b + vb[j]
            media_b = soma_b / j
          }
        }
        se(media_a > media_b){
          escreva("\nA maior média é a dos valores do vetor A\n")
        }
        senao{
          escreva("\nA maior média é a dos valores do vetor B\n")
        }
        escreva("\n")
      }
      se(menu == 16){
        para(i = 0; i < 10; i++){
          maior_a = va[i]
          se(va[i] > maior_a){
            maior_a = va[i]
          }
        }
        para(j = 0; j < 10; j++){
          maior_b = vb[j]
          se(vb[j] > maior_b){
            maior_b = vb[j]
          }
        }
        escreva("\nMaior valor do vetor A: ", maior_a, "\n")
        escreva("\nMaior valor do vetor B: ", maior_b, "\n")
        escreva("\n")
      }
      se(menu == 17){
        para(i = 0; i < 10; i++){
          menor_a = va[i]
          se(va[i] < menor_a){
            menor_a = va[i]
          }
        }
        para(j = 0; j < 10; j++){
          menor_b = vb[j]
          se(vb[j] > menor_b){
            menor_b = vb[j]
          }
        }
        escreva("\nMaior valor do vetor A: ", menor_a, "\n")
        escreva("\nMaior valor do vetor B: ", menor_b, "\n")
        escreva("\n")
      }
      se(menu == 18){
        para(i = 0; i < 10; i++){
          maior_a = va[i]
          se(va[i] > maior_a){
            maior_a = va[i]
          }
        }
        para(j = 0; j < 10; j++){
          maior_b = vb[j]
          se(vb[j] > maior_b){
            maior_b = vb[j]
          }
        }
        se(maior_a > maior_b){
          escreva("\nO vetor com maior valor é o A\n")
        }
        senao{
          escreva("\nO vetor com maior valor é o B\n")
        }
        escreva("\n")
      }
    }
  }
}
