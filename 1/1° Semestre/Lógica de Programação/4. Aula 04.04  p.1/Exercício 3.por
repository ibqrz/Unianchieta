/*Ler cinco valores numéricos inteiros, identificar e apresentar o maior e o menor valor informado dentre
os valores lidos. Atenção, não deve ser realizada ordenação deles, não deve ser realizado uso de
vetores e nem comandos de repetição.*/

programa {
  funcao inicio() {
    inteiro  Maior = 0, Menor = 0, Valor1, Valor2, Valor3, Valor4, Valor5

    escreva("Informe cinco valores: \n")
    leia(Valor1, Valor2, Valor3, Valor4, Valor5)

    se (Valor1 > Valor2) {
      Maior = Valor1 
      Menor = Valor2
    }
    senao { 
      Menor = Valor1
      Maior = Valor2
    }

    se(Maior < Valor3){
      Maior = Valor3 
    }
    senao se(Menor > Valor3){
      Menor = Valor3 
    }

    se(Maior <  Valor4){
      Maior = Valor4 
    }
    senao se(Menor > Valor4){
      Menor = Valor4
    }
    
    se(Maior < Valor5){
      Maior = Valor5
    }
    senao se(Menor > Valor5){
      Menor = Valor5 
    }

    escreva("\nO maior valor é: \n", Maior, "\nO menor valor é: \n", Menor, "\n")
  }
}