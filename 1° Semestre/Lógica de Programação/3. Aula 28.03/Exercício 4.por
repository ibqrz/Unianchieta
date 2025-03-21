/*EXIBIR DIFERENÇA 2 VALORES: Crie um programa que leia dois valores numéricos inteiros quaisquer
em qualquer ordem, o programa deverá identificar qual é o menor e maior valor, e então deverá
exibir o valor da diferença de valor subtraindo o menor valor do maior valor.*/

programa {
  funcao inicio() {
    inteiro PrimeroValor, SegundoValor, Diferenca

    escreva ("Digite o primeiro valor: \n")
    leia (PrimeroValor)
    escreva ("Digite o segundo valor: \n")
    leia (SegundoValor)

    se (PrimeroValor > SegundoValor){
      Diferenca = PrimeroValor - SegundoValor

      escreva ("O primeiro valor é maior e o segundo menor e a diferença entre eles é: \n", Diferenca)
    }
    senao{
      Diferenca = SegundoValor - PrimeroValor
      
      escreva ("O segundo valor é maior e o primeiro menor e a diferença entre eles é: \n", Diferenca)
    }
  }
}
