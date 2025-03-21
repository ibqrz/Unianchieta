programa {
  funcao inicio() {
    
    real Nota1, Nota2, Nota3, MediaPonderada

    escreva (":CALCULE A MÉDIA:: \n")
    escreva ("Digite as três notas: \n")
    leia (Nota1, Nota2, Nota3)

    MediaPonderada = (Nota1 * 20 + Nota2 * 30 + Nota3 * 50) / 100

    escreva ("\nMédia Final: \n", MediaPonderada)

  }
}
