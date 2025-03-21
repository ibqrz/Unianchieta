programa {
  inclua biblioteca Matematica -->mat
  
  funcao inicio() {
    real Peso, Altura, IMC

    escreva("Informe, respectivamente, os valores de seu peso e altura: \n")
    leia (Peso, Altura)

    se (0 > Peso > 160 ou  1.0 > Altura > 2.30){
      escreva("Um dos valores informados não está dentro da faixa permitida!")
    }
    senao {
      IMC = Peso / (mat.potencia(Altura, 2))
    }
    se (IMC < 18.5){
    escreva("IMC: magreza.")
    }
    senao se (IMC == 18.5 ou IMC < 24.9){
      escreva("IMC: normal.")
    }
    senao se (IMC == 25 ou IMC < 29.9){
    escreva("IMC: sobrepeso grau 1.")
    }
    senao se (IMC == 30 ou IMC < 39.9){
      escreva("IMC: obesidade grau 2.")
    }
    senao se (IMC >= 40){
      escreva("IMC: obesidade grave grau 3.")
    }
  }
}
