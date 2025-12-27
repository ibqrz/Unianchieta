/*MENU CARACTERES – Crie uma aplicação que deverá conter um menu que ao invés de utilizar números
inteiros para escolha da opção, deverá utilizar letras (caracteres), a aplicação deverá apresentar o
menu conforme abaixo:
SISTEMA DE CONTROLE DE ESTOQUE
A – CADASTROS
B – Clientes
C – Fornecedores
D – Vendedores
I – RELATÓRIOS
J – Vendas por mês
K – Clientes cadastrados
O – PROCESSAMENTO
P – Importar estoques.
Q – Exportar vendas.
Z – Sair
Digite a letra do menu desejado:  */

programa {
  funcao inicio() {
    caracter Opcao_Menu, Sub_Opcao1, Sub_Opcao2, Sub_Opcao3

    enquanto(Opcao_Menu != "Z" e Opcao_Menu != "z"){
    escreva("\n::SISTEMA DE CONTROLE DE CADASTRO::\n")
    escreva("A – CADASTROS\n")
    escreva("I - RELATÓRIOS\n")
    escreva("O - PROCESSAMENTO\n")
    escreva("Z - SAIR\n")
    escreva("\nDigite a opção: \n")
    leia(Opcao_Menu)

    se(Opcao_Menu == "A" ou Opcao_Menu == "a") enquanto(Sub_Opcao1 != "Z" e Sub_Opcao1 != "z"){
      escreva("\n::CADASTROS::\n")
      escreva("B - Clientes\n")
      escreva("C - Fornecedores\n")
      escreva("D - Vendedores\n")
      leia(Sub_Opcao1)
      escreva("Opção escolhida: \n", Sub_Opcao1,"\n")
    }

    se(Opcao_Menu == "I" ou Opcao_Menu == "i") enquanto(Sub_Opcao2 != "Z" e Sub_Opcao2 != "z"){
      escreva("\n::RELATÓRIOS::\n")
      escreva("J - Vendas por mês\n")
      escreva("K - Clientes cadastrados\n")
      leia(Sub_Opcao2)
      escreva("Opção escolhida: \n", Sub_Opcao2,"\n")
    }

    se(Opcao_Menu == "O" ou Opcao_Menu == "o") enquanto(Sub_Opcao3 != "Z" e Sub_Opcao3 != "z"){
      escreva("\n::PROCESSAMENTO::\n")
      escreva("P - Importar extoques\n")
      escreva("Q - Exportar vendas\n")
      leia(Sub_Opcao3)
      escreva("Opção escolhida: \n", Sub_Opcao3,"\n")
    } 
    }
  }
}

