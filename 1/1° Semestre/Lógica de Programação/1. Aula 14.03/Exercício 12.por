programa {
  funcao inicio() {
    
  real MediaFinal, NotaProva1, NotaProva2, Atividades1, EAD1, Avaliativa1, Atividades2, EAD2, PLURI,Avaliativa2

  escreva ("::CALCULAR MÉDIA FINAL::\n")
  escreva ("\nDigite, respectivamente, as notas das primeiras atividades, ead e avaliativa: \n")
  leia (Atividades1, EAD1, Avaliativa1)
  escreva ("\nDigite, respectivamente, as notas das segundas atividades, ead, avaliativa e PLURI: \n")
  leia (Atividades2, EAD2, Avaliativa2, PLURI)

  NotaProva1 = (Atividades1 * 20 + EAD1 * 20 + Avaliativa1 * 60) / 100
  NotaProva2 = (Atividades2 * 20 + EAD2 * 20 + PLURI * 20 + Avaliativa2 * 40) / 100
  MediaFinal = (NotaProva1 * 40 + NotaProva2 * 60) / 100

  escreva ("\nMédia das primeiras avaliações: \n", NotaProva1)
  escreva ("\nMédia das segundas avaliações: \n", NotaProva2)
  escreva ("\nMédia Final: \n", MediaFinal)

  }
}
