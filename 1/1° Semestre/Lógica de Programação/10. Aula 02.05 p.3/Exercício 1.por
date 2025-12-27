/*Crie uma aplicação console que solicite o NOME e também o
NÚMERO DE REPETIÇÕES do usuário, a aplicação deverá então imprimir um texto composto por um
contador e o nome (X – NOME) onde o contador iniciará em 1 e terminará no número fornecido pelo
usuário. Após o término do processamento, deverá perguntar para o usuário se ele deseja continuar
(“Deseja repetir o processamento? (0 = Não; 1 = Sim)”, se o usuário responder Sim, então o processo
deverá ser novamente executado. Dica: Utilize o comando enquanto ... (while).*/

programa {
  funcao inicio() {
    cadeia nome[100] 
    inteiro contador = 1, repetir = 1, i = 1, numero_repeticao  

    enquanto(repetir == 1){
      escreva("Informe a quantidade de nomes que serão informados\n")
      leia(numero_repeticao)

      para(i = 1; i <= numero_repeticao; i++){
        escreva("Nome: \n")
        leia(nome[i])
      }
      
      escreva("\n")
      
      para(i = 1; i <= numero_repeticao; i++){
        escreva(i, "- Nome: ", nome[i], "\n")
      }

      escreva("\nDeseja repetir o processamento?\n")
      escreva("0. NÃO\n")
      escreva("1. SIM\n")
      leia(repetir)
    }
  }
}
