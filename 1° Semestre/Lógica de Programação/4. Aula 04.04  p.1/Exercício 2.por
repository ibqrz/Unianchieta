/*Ler um valor numérico inteiro que seja na faixa de valores de 1 até 9. O programa deve apresentar a
mensagem “O valor está na faixa permitida!”, caso o valor esteja fora da faixa deverá exibir a
mensagem “O valor informado não é permitido pois não está na faixa de 1 a 9”.*/

programa {
  funcao inicio() {
    inteiro Valor_Numerico

    escreva ("Informe um valor na faica de valores de 1 até 9: \n")
    leia (Valor_Numerico)

    se (Valor_Numerico >= 1 e Valor_Numerico <=9){
      escreva ("O valor informado está na faixa permitida! \n")
    }
    senao {
      escreva ("O valor informado não está na faixa de 1 a 9! \n")
    }
  }
}
