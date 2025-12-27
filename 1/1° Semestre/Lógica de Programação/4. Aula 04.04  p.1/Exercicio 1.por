/*Ler um valor inteiro positivo (não permitir valores negativos) e apresentar uma mensagem informando
se o valor é um número par ou ímpar, sua raiz quadrada (faça importação de biblioteca para auxílio
desta opção)*/

programa {
  inclua biblioteca Matematica --> mat

  funcao inicio() {
    inteiro Numero_Positivo, Resultado_Raiz_Quadrada

    faca 
    {
      escreva ("Informe um número positivo: \n")
      leia (Numero_Positivo)
    } enquanto (Numero_Positivo < 0)

    Resultado_Raiz_Quadrada = mat.raiz(Numero_Positivo,2)

    se (Numero_Positivo%2 == 0){
      escreva ("O número é par e sua raiz quadrada é: \n", Resultado_Raiz_Quadrada)
    }
    senao {
      escreva ("O número é ímpar e sua raiz quadrada é: \n", Resultado_Raiz_Quadrada)
    }
  }
}