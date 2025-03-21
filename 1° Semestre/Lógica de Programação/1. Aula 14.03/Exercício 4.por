programa {
  funcao inicio() {
    
    inteiro AnoAtual, AnoNascimento, DiasVividos

    escreva ("::CALCULE O TOTAL DE DIAS VIVIDOS:: \n")
    escreva ("\nDigite seu ano de nascimento: \n")
    leia (AnoNascimento)
    escreva ("\nDigite o ano atual: \n")
    leia (AnoAtual)

    DiasVividos = (AnoAtual - AnoNascimento) * 365

    escreva ("\nDias vividos: \n", DiasVividos)

  }
}
