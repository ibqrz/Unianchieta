/*Crie uma aplicação que deverá realizar a
soma de valores correspondente a salários, esta aplicação deverá logo de entrada solicitar um salário,
após o usuário informar o valor, deverá perguntar “Deseje informar outro salário (0 = Nao, 1 = Sim)?”
caso o usuário informe “Sim”, deverá solicitar outro salário e repetir o processo até que o usuário
informe “Não”, no final do processamento deverá ser exibida a mensagem “A soma dos salários
informados e: XXX.”. Observação: 5 é o número máximo de salários informados, então mesmo que o
usuário diga que deseja continuar informando, após atingido o número máximo a aplicação deverá
parar. */

programa {
  funcao inicio() {
    real salario, soma = 0, menu, cont = 0

    escreva("..::SOMAR SALARIOS (MÁXIMO 5 OU ATÉ INFORMAR ‘NÃO’)::..")

    faca{
      escreva("\nInforme um salário: \n")
      leia(salario)
      soma = soma + salario
      cont++
   
      se(cont < 5){
        escreva("\nDeseja informar outro salário: \n")
        escreva("0. NÃO\n")
        escreva("1. SIM\n")
        leia(menu)
      }
      senao{
        menu = 0
      }
    } enquanto(menu != 0)
    escreva("\nSoma dos salários informados: \n", soma, "\n")
  }
}

