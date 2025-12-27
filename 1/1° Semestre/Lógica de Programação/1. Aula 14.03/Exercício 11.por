programa {
  funcao inicio() {
    
    real Reais, Dolar, Euro

    escreva ("::CONVERTA REIAS EM DOLAR E EURO:: \n")
    escreva ("\nDigite o valor em reias que deseja converter para dolar e euro: \n")
    leia (Reais)

    Dolar = Reais * 0.20
    Euro = Reais * 0.18

    escreva ("\nValor convertido de reais em dolares: \n", Dolar)
    escreva ("\nValor convertido de reais em euros: \n", Euro)

  }
}
