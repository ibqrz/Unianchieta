programa {

  inclua biblioteca Matematica-->mat

  funcao inicio() {
    
  real Volume, Altura, Raio, Exponente = 2

  escreva ("::CALCULE O VALOR DO VOLUME DE UMA LATA DE ÓLEO:: \n")
  escreva ("\n Digite, respectivamente, o valor da altura da lata de óleo e seu raio: \n")
  leia (Altura, Raio)

  Volume = 3.14149 * mat.potencia(Raio, Exponente) * Altura

  escreva ("\nVolume da lata de óleo: \n", Volume, " centímetros cubicos")

  }
}
