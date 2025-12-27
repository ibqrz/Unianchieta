programa {
  
  inclua biblioteca Matematica-->mat 

  funcao inicio() {

  real AreaCircunferencia, Raio, Exponente = 2, Pi = 3.14

  escreva ("::CALCULE A ÁREA DA CIRCUNFERÊNCIA:: \n")
  escreva ("\nDigite o valor do raio da circunferência: \n")
  leia (Raio)

  AreaCircunferencia = Pi * mat.potencia(Raio, Exponente)

  escreva ("\nÁrea da cincunferência: \n", AreaCircunferencia)
    
  }
}
