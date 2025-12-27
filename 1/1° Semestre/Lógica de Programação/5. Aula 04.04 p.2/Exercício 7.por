/*Crie uma aplicação que deve solicitar do usuário 5 valores inteiros
quaisquer, a aplicação deverá apresentar duas mensagens de saída, a primeira deverá informar a
quantidade de números pares e ímpares fornecidos, a segunda deverá informar qual foi o tipo de
número (par/ímpar) mais fornecido.*/ 

programa {
  funcao inicio() {
    inteiro A, B, C, D, E, Par = 0, Impar = 0

    escreva("Informe 5 valores inteiros: \n")
    leia(A, B, C, D, E)

    se(A % 2 == 0){
      A = Par
      Par = Par + 1
    }
    senao se(A % 2 != 0){
      A = Impar
      Impar = Impar + 1
    }

    se(B % 2 == 0){
      B = Par
      Par = Par + 1
    }
    senao se(B % 2 != 0){
      B = Impar
      Impar = Impar + 1
    }

    se(C % 2 == 0){
      C = Par
      Par = Par + 1
    }
    senao se(C % 2 != 0){
      C = Impar
      Impar = Impar + 1
    }

    se(D % 2 == 0){
      D = Par
      Par = Par + 1
    }
    senao se(D % 2 != 0){
      D = Impar
      Impar = Impar + 1
    }

    se(E % 2 == 0){
      E = Par
      Par = Par + 1
    }
    senao se(E % 2 != 0){
      E = Impar
      Impar = Impar + 1
    }
    
    se(Par > Impar){
      escreva("\nA maioria dos valores informados são pares.\n")
    }
    senao{
      escreva("\nA maioria dos valores informados são ímpares.\n")
    }
  }
}
