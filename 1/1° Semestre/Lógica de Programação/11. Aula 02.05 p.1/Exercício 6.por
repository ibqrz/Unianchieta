/*Crie uma aplicação console que deverá ser responsável pelo cadastro de 05
alunos aos, os dados cadastrais de cada aluno deverão ser: ra, primeiro nome, mensalidade. A
aplicação deverá conter o menu com as opções abaixo:
..:: CADASTRO DE ALUNOS ::..
1. Cadastrar (deverá solicitar os dados de cada um dos 05 alunos do usuário).
2. Relatório (deverá exibir na tela as informações de todos os alunos cadastrados).
3. Pesquisar RA (deverá solicitar do usuário um RA e baseado no RA deverá exibir os dados do
aluno correspondente ao RA informado).
4. Média mensalidades (deverá exibir o valor médio baseado nas mensalidades cadastradas).
5. Aluno com maior ra (deverá identificar dentre os alunos cadastrados qual é o que contêm o
maior ra e então exibir os dados dele na tela) */

programa {

  funcao inicio() {
  inteiro ra[5], mensalidade[5], menu, i = 0, media, ra_buscar, ra_maior = 0
  cadeia nome[5]
    enquanto(menu != 0){
      escreva("..::CADASTRO DE ALUNOS::..\n")
      escreva("1. Cadastrar\n")
      escreva("2. Relatório\n")
      escreva("3. Pesquisar RA\n")
      escreva("4. Média mensalidades\n")
      escreva("5. Aluno com maior RA\n")
      escreva("0 . SAIR\n")
      leia(menu)
    
      se(menu == 1){
        para(i = 0; i < 5; i++){
          escreva("\nInforme o primeiro nome do aluno(a): \n")
          leia(nome[i])
          escreva("\nInforme o RA do aluno(a): \n")
          leia(ra[i])
          escreva("\nInforme a mensalidade do aluno(a): \n")
          leia(mensalidade[i])
        }
      }
      se(menu == 2){
        escreva("\n")
        para(i = 0; i < 5; i++){ 
          escreva("Aluno(a): ", nome[i], " RA: ", ra[i], " Mensalidade: ", mensalidade[i], "\n")
        }
        escreva("\n")
      }
      se(menu == 3){
        escreva("\n")
        escreva("Busque por um RA: ")
        leia(ra_buscar)
        para(i = 0; i < 5; i++){
          se(ra_buscar == ra[i]){
            escreva("Aluno(a): ", nome[i], " RA: ", ra[i], " Mensalidade: ", mensalidade[i], "\n")
          }
        }
      }
      se(menu == 4){
          escreva("\n")
          para(i = 0; i < 5; i++){
          media = (media + mensalidades[i]) / i
          }
          escreva("Média das mensalidades: ", media, "\n")
      }
      escreva("\n")
      se(menu == 5){
        para(i = 1; i < 5; i++){
          se(ra[i] > ra[i-1]){
            ra_maior = i 
          }
        }
      escreva("Aluno(a): ", nome[ra_maior], " RA: ", ra[ra_maior], " Mensalidade: ", mensalidade[ra_maior], "\n")
      }
      escreva("\n")
    }
  }
}