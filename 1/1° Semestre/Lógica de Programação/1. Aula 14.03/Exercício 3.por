programa {
  funcao inicio() {
  
  real AtividadesPresenciais, AtividadesOlines, Prova1, Prova2, MediaFinal

  escreva ("::CALCULE A MÉDIA:: \n")
  escreva ("\nDigite, respectivamente, as notas das atividades presenciais, atividades onlines, prova 1 e prova 2: \n")
  leia (AtividadesPresenciais, AtividadesOlines, Prova1, Prova2)
    
  MediaFinal = (AtividadesPresenciais * 10 + AtividadesOlines * 20 + Prova1 * 30 + Prova2 * 40) / 100

  escreva ("\nMédia Final: \n", MediaFinal)  
  

  }
}
