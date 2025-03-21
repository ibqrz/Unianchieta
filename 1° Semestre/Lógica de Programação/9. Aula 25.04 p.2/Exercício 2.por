/*MENU DE OPÇÕES COM SUB-MENU – Crie uma aplicação que consiste em um menu com sub-menus,
esta aplicação deverá corresponder a um sistema de cadastro conforme o exemplo abaixo, por hora,
o sistema de menu deverá apenas apresentar mensagens dizendo “Pressionada a opção XX” após
seleção de cada opção, note também que ao entrar em um determinado sub-menu, o sistema deverá
ficar neste até sair, e quando sair dele deve voltar para o menu principal. Dica: Utilize um looping para
o menu principal, dentro dele, identifique a sub-opção digitada, e então crie outro looping interno para
controle das opções dos sub-menus.
..:: MENU SISTEMA CLIENTES ::..
1. CLIENTES
11. CADASTRAR CLIENTE
12. ALTERAR CLIENTE
13. PESQUISAR CLIENTE
14. EXCLUIR CLIENTE
19. SAIR
2. FORNECEDORES
21. CADASTRAR FORNECEDOR
22. ALTERAR FORNECEDOR
23. PESQUISAR FORNECEDOR
24. EXCLUIR FORNECEDOR
29. SAIR
3. CIDADES
31. CADASTRAR CIDADE
32. ALTERAR CIDADE
33. PESQUISAR CIDADE
34. EXCLUIR CIDADE
39. SAIR
9. SAIR  */

programa {
  funcao inicio() {
    inteiro Menu_Principal, Sub_Menu1, Sub_Menu2, Sub_Menu3 

    enquanto(Menu_Principal != 9){
      escreva("\n..:: MENU SISTEMA CLIENTES ::..\n")
      escreva("\n1. Clientes\n")
      escreva("2. Fornecedores\n")
      escreva("3. Cidades\n")
      escreva("9. SAIR\n")
      leia(Menu_Principal)

      se(Menu_Principal == 1) enquanto(Sub_Menu1 != 19){
        escreva("\n::CLIENTES::\n")
        escreva("\n11. Cadastrar cliente\n")
        escreva("12. Alterar cliente\n")
        escreva("13. Pesquisar cliente\n")
        escreva("14. Excluir cliente\n")
        escreva("19. SAIR\n")
        leia(Sub_Menu1)
        escreva("\nA opção escolhida foi: ", Sub_Menu1, "\n")
      }

      se(Menu_Principal == 2) enquanto(Sub_Menu2 != 29){
        escreva("\n::FORNECEDORES::\n")
        escreva("\n21. Cadastrar fornecedor\n")
        escreva("22. Alterar fornecedor\n")
        escreva("23. Pequisar fornecedor\n")
        escreva("24. Excluir fornecedor\n")
        escreva("29. SAIR\n")
        leia(Sub_Menu2)
        escreva("\nA opção escolhida foi: ", Sub_Menu2, "\n")
      }

      se(Menu_Principal == 3) enquanto(Sub_Menu3 != 39){
        escreva("\n::CIDADES::\n")
        escreva("\n31. Cadastrar cidade\n")
        escreva("32. Alterar cidade\n")
        escreva("33. Pequisar cidade\n")
        escreva("34. Excluir cidade\n")
        escreva("39. SAIR\n")
        leia(Sub_Menu3)
        escreva("\nA opção escolhida foi: ", Sub_Menu3, "\n")
      }

    }
  }
}
