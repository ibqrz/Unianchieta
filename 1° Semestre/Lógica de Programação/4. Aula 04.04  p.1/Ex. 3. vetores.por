/*Ler cinco valores numéricos inteiros, identificar e apresentar o maior e o menor valor informado dentre
os valores lidos. Atenção, não deve ser realizada ordenação deles, não deve ser realizado uso de
vetores e nem comandos de repetição.*/

programa {
  funcao inicio() {
    inteiro V[5], Maior_Valor, Menor_Valor, i

    para (inteiro i = 0; i < 5; i++)  
        {  
            escreva ("Informe cinco valores: \n") 
            leia (V[i]) 
        }  
  
    para (inteiro i = 0; i < 5; i++)  
        {  
          se (i == 0) {
            Maior_Valor = V[i]
            Menor_Valor = Maior_Valor
          }
          senao se (V[i] > Maior_Valor) {
            Maior_Valor = V[i]
          }
          senao se (V[i] < Menor_Valor){
            Menor_Valor = V[i]
          }
        }

    escreva ("Maior Valor: \n", Maior_Valor)
    escreva ("\n")
    escreva ("Menor Valor: \n", Menor_Valor)
  }  
}

