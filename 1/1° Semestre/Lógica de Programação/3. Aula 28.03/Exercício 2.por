/* PAR * 2, ÍMPAR – 3: Crie um programa que deverá solicitar um determinado valor inteiro, o valor
deverá ser verificado, caso seja um valor par deverá multiplicar por dois, caso o valor seja ímpar,
deverá subtrair 3. O programa deverá exibir o resultado da operação realizada.*/

programa {
  funcao inicio() {
    inteiro NumeroInteiro, CasoPar, CasoImpar 

    escreva ("Digite o número: \n")
    leia (NumeroInteiro)

    se (NumeroInteiro%2 == 0){
      CasoPar = NumeroInteiro * 2 
      
      escreva ("O resultado da operação é: \n", CasoPar)
    }
    senao { 
      CasoImpar = NumeroInteiro - 3

      escreva ("O resultado da operação é: \n", CasoImpar)
    }
  }
}
